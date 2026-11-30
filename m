Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999366;
	b=JUQRX7p5ukaPClmOWrNTqftq1OOH3t8pYWNAbPQJI+DmNa5ZDswTmhArVR3LCdlfNFCZ
	 iKy1n7XPrQR2L1Y07ZOCudacVEWHUsudNU6r9zBWII9qWm9zBNapcuAHtTzT+3rXv/jfF
	 BPHk/RTojxScebNU19NgOeNokqMHPJlI9i7XWn8uQoFdupf8e5+ha1NT1fpYccrZ49rzF
	 +KKB7FIBSp3vCAFO04lcUJrVW3QC+ugTWRhnAq1FtVjtK7cAtneWeSOP1pzi6/i2XNc/F
	 ZtFGZeAw4dcMpX1wayF+aOJjxtjjoNvWk5RXO1UUQ/BRPm/RmNwy+oH5sJqtFW3a86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
	b=i5Q2XkLXf2zPf8a3dVmNvE0mK3+Nbt7jijBJVoJ6TrHrVEd1Bf1QoCEk1XgTmOJoD/j6
	 HrlpprlJTqvPpjJAftDJ1dW6uWiqledeQ2S5Z15qNW1wEzmke0zDXZ1HxxSz3+XY4bYUY
	 hzc1NVqSTehQXT+ad7KOPqOvVa5NgPijoXM2Vg4bK/edGVouAitaaw8oeGSVJG8Krw1bn
	 3ntVJMjNqMSyh8PUB8GFeN40iZazo+92AhUw83ELFVQQcLGcwTd5fM/HMoGb2JRWgsHvN
	 zKaiWaQJjiAFBabmWuqiYBujk5nOMmZlFR55B4uPf7r9prQ1jA5nhuD7hqfNJbZ9sSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqGEVZJT;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8562A606A327
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 00:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8562A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqGEVZJT
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1365024c88.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 16:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795999365; x=1796604165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
        b=GqGEVZJTiMaKUMlKScdI0gg9aq0IiHaYssxNoEYSQ1v7sGkgVYHGdsRHWF5TzOdpV2
         Jphv5SXE9192C7ctHphIgUvEROL6WqKAxgtXHCElmUr1paadRTRIXherXAv6WDYaxear
         A08SSZggPZNL0/kJ3cvh5y3Hqa8mb1HB0PqA1egtyOB/ZdLNfAG9ms7fY2gWOT7snaPR
         /I2pcQqtiF2Cok1hLgJo8muTcjdmZFaYCLk8XVUYwGhHBASSKUlRgQE7PUb4TChHL/lz
         h3GCgrd4EB/nhqWg9j5gqbncF2+7OkuGWi7/DNDGF4STHyXFE7J98UOxyyEKhrFHwMzr
         Wqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795999365; x=1796604165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aIRBaysvFTau8YgYmr5kg4oQ3sjvvfE/BgLd7FLh9Yc=;
        b=jMiuBZZptJtBBw5IiPVMoYg9IvJFrchGeGmfUDIlRl+t6IcGO9nH5cD9aQgLdFIVVA
         F62t/m3lYhGjYEBLxDoLKvb5ksBubSAurzG5DBcyMdk3MYZz2iXGKmLts23xKRqQpHh5
         Ou+nP48qDWrRaNvarl2D2YgBeNmx/jK7m24tet4WZYog7+bBTb5jXOWuJrY5ssBW5nCx
         kgu5/YfcNO31NgmQ8bWPWtG7iBpcJJRqyVXBVBi7O6v5su5QAZWhz5Vzr7APXUkSmlq1
         vXCmAwcM2a8SS6cUWKdALCPUPEy4e+Kgp9QSpC0JFNyL5AWrqK1LZUz6eoD0nER32kP+
         W9vA==
X-Gm-Message-State: APuU4Z8JK52pJkJ7c7aSO5YxfCtLBbfAKh7ek1PKhAz6a95WBJiVaakL
	vvefOr1RR+ZpQGaankofs+S3VlVe8XUxj2jm6ZC7xIqlWlsJ3jyEDC7672aUdRwz
X-Gm-Gg: AZFdTZfBIqaRSnu++TOrYd+LFyt0n3240wfjMNBaew6wgbDhwfDa3crzNQ5wJkWgJu5
	r/VvYxv8eZeromWMgwC+WbUiByrogQYhRoxdVFnufElJmxKJ1zRKQRXWuOA0fPcsIWBIxfLCXGI
	79mU397hiCVi56Vd9W/8XMCR6G/0Db0yevOW3513VrhhXBzjmeGC3DBUGM4NjxDZx1SRkZ/hgUr
	mBHs/69QaTlY7MHHFBBskdBr6f5wKQzxMSH8l+hPZdd8ourHzQ+V5YDF5Dk53kr/jUdfy/h6clo
	o54n7TKzk4AsWU8IYQEVipKGtQxCo60siJ7UD3V137aR8HrF1iA/M06zv4v4oqPYq2OIXm+72Rk
	x6VF/DSHXINRU55m8a6vgBxTw1vle7If0emowlLhfBIEHYcPrlvFe6i1YNXn/VjbB3EJ2x9JNKk
	wXn3172ai90h4MwxrPEIU9Xsa2Fu7okM4WCaBGmJv6sty2MUCGVuJ/q5iCfFxa7JIk2sVbMybk3
	AD1fbgm4ZIH2HQ+RiFCc+gv0c+m0vWh5J9ao8B/kN3P/xFqArilAwxjLBVW3XNp6spA/VgL3DN3
	G0lXbGKcsHuAOWDBGBv2/swlg0aYnyGi02h4QyI/7bJYLuZCsR9oOniPuB/1C3hGKRhvNLTOTnW
	ywcbla00qCG/y0H86n8pP7aQoYPgO9KahGd1dAMUx0W7SpA==
X-Received: by 2002:a05:7301:da86:b0:386:d481:8160 with SMTP id 5a478bee46e88-386d48183aemr12912807eec.37.1795999364675;
        Sun, 29 Nov 2026 16:42:44 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:acfc:b097:c948:cd8c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm88014290eec.7.2026.11.29.16.42.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 16:42:44 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: Dave Seddon <dave.seddon.ca@gmail.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Yotam Gigi <yotamg@mellanox.com>,
	Thomas Graf <tgraf@suug.ch>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net 1/3] net/sched: cls_matchall: return the new filter from mall_change()
Date: Sun, 29 Nov 2026 16:42:39 -0800
Message-ID: <20261130004241.4025907-2-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Return the new filter through *arg, as the other classifiers do. head
is always NULL at that point, so the RTM_NEWTFILTER notification for a
matchall add has handle 0 and no TCA_OPTIONS:

  # tc monitor &
  # tc filter add dev d0 ingress pref 10 protocol ip matchall action pass
  added filter dev d0 ingress protocol ip pref 10 matchall chain 0

With this patch it carries handle 0x1, the flags and the action.

Fixes: fd62d9f5c575 ("net/sched: matchall: Fix configuration race")
Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 net/sched/cls_matchall.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/sched/cls_matchall.c b/net/sched/cls_matchall.c
index 6ece63b82775..52be7660b682 100644
--- a/net/sched/cls_matchall.c
+++ b/net/sched/cls_matchall.c
@@ -230,7 +230,7 @@ static int mall_change(struct net *net, struct sk_buff *in_skb,
 
 	tcf_proto_update_usesw(tp, new->flags);
 
-	*arg = head;
+	*arg = new;
 	rcu_assign_pointer(tp->root, new);
 	return 0;
 
-- 
2.56.0

