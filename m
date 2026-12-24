Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146637;
	b=dzj9im38arEvAkTLOh2WzbM/c4e+1F6nulIG7OmArVSlS2MQQ733uiezKIOA5nqaj7yz
	 mVfkB7M1hV+tUSCC1GDbm6097eRw6Ts5PUSjge1wq09QkBog5enbsSbthczqQJ434beyG
	 P0d25Uw8dkE8JGJxxlUaw7+d5ANjDsGXnqw3HTmV8ARd1fOfbZ6HWaLXyVNShJyDb0gsv
	 IJCzYF8Q1pJUxdqYKXdBHgKdkuW/jA4zU4ii1AGH1zlHfa3oYU8NemIk0ZBUqH9y3qX/O
	 rUAE3Jm9ZDAdEyEltmeX8dw6nDcw8lwhq9yaoQFVXLwpkZYLiBVrKK84sTqI7HXoupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4CXL1GPtFu5DeKd3pTRgqnM9NcYVO2S0MP88h8SaoBk=;
	b=X15fXK0zIANYSGwLjRWOC8h0vhzZjAcCaQtxMepaw6A0MDogfY1MqidC3tW+LJe3heZI
	 /tYTI+AqQrx/PeXLxHNEwnUkVBocryNNYnXeJAdovsj13ScGVjNunNk50/GHuLKtLt4EC
	 ubrBugy1KZagdC2UUAmtlZfrrU3NV9hq/boDZpF6+LBq+rDjWa+6h/dWYYunRiqDMDm9g
	 cz8xaKYh0qKtGwwlGBBTKWJvVNMrPoEUKWGjsoTN+5EBY1q9CzvxHNYXowFqDSUlIyi4N
	 w2SX7Sr/rjF9+l6bzeh1IvyYyfRo8p7Aj1VW5lVDqwwxUD4gQZUJpH+eg0Scoe+sc8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDC5tUF3;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FB6606A33B
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 21:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDC5tUF3
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25506625e9.3
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 13:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798146633; x=1798751433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CXL1GPtFu5DeKd3pTRgqnM9NcYVO2S0MP88h8SaoBk=;
        b=lDC5tUF3Q51Db2MPr4nEufnmj3y6qhLXBIk5mL+azFJFU5WM34YItgDMBijxezUQlS
         3uUegcHvzkLgjd2xlU9Sbwh+84GunATfWmM/2FlYqy0rUjM+j9qtjx7VP4otPdt3r38K
         JM5Y0qhl1oGHQnLwgyIyUR4rfyHBpgsmkUZXvtUQkcPpVhhFvaCIV1Kn4OWxFMrgOPfk
         Dk5xgqZs4mOYp6M/QH7nN1b8Nf385VPi4flShMCSXom9nXwIteUJ7pxFIFmzhlqfzGIJ
         ai7WSnzZKxY4qRlXB9Fr9xFJpmx+1T+vRVT47Us/V62DMEotp5QQ7rX2f5m/9Vnw6/Ht
         NoJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798146633; x=1798751433;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CXL1GPtFu5DeKd3pTRgqnM9NcYVO2S0MP88h8SaoBk=;
        b=WxjNl2FSI189/dXXieUrQZjQnaEHFuQvwIiLL38D/PAh1jN+PEudRyK32VNWUDhEaS
         WzPutOYGx9ACX09HZC0COIgPQEY2o7H5Zygo6FRciRDMSLi3ptZ499xz9I9NEgSKaaDE
         9VzqJrFwCmwIVij/6kY+U/1NC/TbWV2fFsDozAgTJhXB66y8+A16GRCoI2EP/Dn/z9Z/
         IUSNqIwQZeahd1aphezu+sEM1qcklZg+P2dBosuNjcYAq3nR1pdqkpF8Ix/OjpbvJFwG
         NUHrblAYM8khx8QiWmqdAFT0pMAJ1jte+7mrGazfwMb+UvE8WNbqRI4QLLcxdcMOXkrc
         TTJg==
X-Forwarded-Encrypted: i=1; AL+hErFORu4t21zIX7CuE85JoKPBH95XG3M0h7yIXI1R6ATi4JkRr5snxHym1MGJGhojTl6GmlJpQKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNfq08Jm1umofhlrPSq+tOR0iHo3lwTIgkPJMPFUsNwcLGZebf
	9gMSGduxYlK35KPsKIjjlssPLXs008Gft49JZ60uZiNjEyQeC7tfcP+4
X-Gm-Gg: AZFdTZcPbCn+4PF6L9YUSvJJVT4o/mtMxxts8/jsN5vxl72kozUGIO5htKVhABguprx
	GYXR7RUl6nD17iZvIe7n6NuIsYJr6H84G3Vdkp40+Iv+hfmD3wYvNV+2FPQS07F7fbUWDbSi3Gt
	gN2SgnHEZo0in/F/JXmINKTLGP/yyu/JkNZUDsLJjd5unXCwkLEyaB0v0UzzS28vMvYEZofs4Ax
	QXcaTYDiNyaZNGd9PWZRcpgthAeOfL1Fbj+ISwbQcpNa6BagLWfR1LtboHq5D8hQI9B3r0XFbSP
	6biAcK5+FZThXmkRwvXFzBxH+vqMJvOwlHx2h5V/kkU3yYOKFhARS2cvJKya4Viu+tvPAmn8ETU
	Pc+rgC890KPif77jcph2FY1j8vFekHjbKclLk2m0ji/v/O5YHItti3afHus30URsWM6WczjYzDv
	hTtg5xEHxhsD4NN8Lb47NZnwQjoxMj3vmM+Km27fsGOlk7eYOtyB3M604Vw29jd/Z6y9CJzz3yv
	5UFU4ZfMgFVK9niDMZGdIMvYULK1Ip3a6RDofrBogl9ZZA37j+nZruuzkg49EZC5tu2amIQqXXc
	lsnNR+XfKKocvTRTEZFjTrzWD571Ckno7OzeJPq732FErrnNTQ==
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr145621055e9.22.1798146633196;
        Thu, 24 Dec 2026 13:10:33 -0800 (PST)
Received: from metepc ([46.197.185.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm16457154f8f.52.2026.12.24.13.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:10:32 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Mythili Prabhu <mysuryan@cisco.com>,
	Vijay Subramanian <vijaynsu@cisco.com>
Cc: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>,
	netdev@vger.kernel.org
Subject: [PATCH net v2 1/2] net/sched: pie: stop the timer before the final reset
Date: Fri, 25 Dec 2026 00:09:56 +0300
Message-ID: <20261224211010.1884104-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__qdisc_destroy() calls ->reset() without the root lock, while the
adaptation timer is only stopped later in ->destroy(). The timer can run
during the reset and, for example, divide by avg_dq_rate while it is being
cleared.

Shut the timer down first when the last reference is gone.

Fixes: d4b36210c2e6 ("net: pkt_sched: PIE AQM scheme")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
v2: split into one patch per qdisc

 net/sched/sch_pie.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/sched/sch_pie.c b/net/sched/sch_pie.c
index 6b1ac5c543f8..4206dd0af442 100644
--- a/net/sched/sch_pie.c
+++ b/net/sched/sch_pie.c
@@ -536,6 +536,9 @@ static void pie_reset(struct Qdisc *sch)
 {
 	struct pie_sched_data *q = qdisc_priv(sch);
 
+	if (!refcount_read(&sch->refcnt))
+		timer_shutdown_sync(&q->adapt_timer);
+
 	qdisc_reset_queue(sch);
 	pie_vars_reset(&q->vars);
 }
-- 
2.56.1

