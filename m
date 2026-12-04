Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363101;
	b=IvyCTym7ns+KLX0D8jY6fKfn9iRbXmtwI+OyTXrN41s7YPryj8MZ3gZnw5jDa7QdNsz1
	 2T/TjvQNnYDGdZdP3510iAQki/zKHu+uQUzzJNR8rlSvqV6xBTMHsGEuWB4cJCuDfz184
	 5yoNHE/5m4IH8k7mtOSxTkHZgEVADtsrNLNVUKii5crIxFnA8kwQMC98wPSnjs/wDuNQl
	 cFbGZUiANp+V1HMk55JTUmk2vXuYKRK1zSgB5voNgwp0khRNdjlbtLUqyrRJ57kta6Z+3
	 Xj9SrRfFgUrq2YeeEBMalHFS6lxQwZRBkNu2rWd5N1uU8EXwdNRi1y3uybhoI1jd78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UXyGOjtO9TkrpEYVTfTMmgnEBvjKPt1fTrtHZQFkUFg=;
	b=fBE5Vgt1LwrCUD6JMZrrVBAZKIj6dczLV/Amx8R/CrVZovhh7itUL/2qlfC+50frg8Jq
	 ic2S+wmoymekjFCuNnn0m8J64qPPEOe9aGOhP0BjbMKyIkmVhbIm5c1mFXgAT9jilrApV
	 sBNUrclWwnKMos6CadECPM0GrKMrP77AIxecSdUgyfgR3XW6y3HXt5KLLB5jORMyeptkz
	 80ayaWTKqjb/NYDXfgTgojSEuVHwwZ4obz5quorX8umGmt0cUIT7wMiGJW0T1/Rj9zTyP
	 b1hssrl5VR7QUGTXaKU1U8TMo40GWQq6jYw0v0cXOI78lnWIGXo6PUkSI4Z/7UxE5lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VvnyP/QG";
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B88606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 05:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvnyP/QG
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso645957eec.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 21:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363100; x=1796967900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXyGOjtO9TkrpEYVTfTMmgnEBvjKPt1fTrtHZQFkUFg=;
        b=VvnyP/QGwPsr5fRAOkw0VcYFSJ2gFemvP9OnN7r72CPTSGNrTXCXY9ZMhcS8hn9Ess
         2s1e7x3o5YvSu8ElfMijdYFl5tebv840sFCl8oSeHU51fRiw+a6v9mswYPhKkTx+Gc/p
         az6p9vn3JdF04/LyLAldU6CFPx6vjEIRnR3OifUI8ep7dSl2SZFxXlzQI/u7bg5V0xEm
         Ob2GL9XrOvpwp4CUfP/xaaJkc4voleIDmot3vhfd8FaztUjkuZxm4L9cCdXWpEuHZ9zb
         lEt22P7gbEamSYcn2EhN2LMHvFN8xmQXkhWI7ZnO/vrHBIWRTEENELnhEuqSIRos1B64
         E18w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363100; x=1796967900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXyGOjtO9TkrpEYVTfTMmgnEBvjKPt1fTrtHZQFkUFg=;
        b=gShelmPW/cxnkTeRZ3EEdm5P6a8HrUNRAa2weRmDEadXbdhm8VHAWOoKRx07VuhOPe
         +gnWDKPkkVeqcEFlRsv9vXG8nLiAtXkf4zH5UNytv0R/HuFoRxOPRPVUQEgT4uAGnklm
         KjhVqQebYDJYj1uYadFbthkw/sfo0vGSjzl016QGtYJvT2zXPf7twdY3Of3J7/gM5yOp
         GHkpaN1BcX+t33Str/6yp2EEuyoZUQQl0obKcbFk6sTC3R9FPnkO1+Cunt2hD4mFtfo/
         AYEIWosnki/haCjj7oi+2HbWGZXqFdjuCfbeOcOcyVjaAUHpr88XnIdQ+1PpW+CHnQ72
         /aDw==
X-Gm-Message-State: APuU4Z+iibIKIMtZL7afYu4Zv6gCKWYJaTejCzn//cXN0WRPx8sCy5Mr
	qdE4E3LZg+QJKjAmMnrdugcloq+kenRDiqWK8k5itmkDeRdTXKhjTcFK
X-Gm-Gg: AZFdTZfMt/t7qfV1RAVbtdGaebHGr3FqdX6h/Q9COJuNQF2i83jEe+nPGMYZCoiEutp
	cSp+3OgJMu3rsP7iPUWSGDofm4LRVnIXkIcYdCI9WuCf9vVV1s7ETkGVtc5Lx5GAbeVvFlTcB1E
	ZEdZCPPR14I9qJOEm+uwaOBDIK6Q/i7sP6qK9SPyB2u/KDSyt76uRvHMrhTlr0esgST0Lgb4StI
	v7dSpietpVjpW+DOMX4vAU8fiDrgOMxXbyXkOr5jqKtwW4xcBsodZz/pz5l+A+tZSvZ5fO9N4D1
	f5pTxUM5MeaZLS8mx8VM1dvw+trFQd0JeE/2NsPe35MV9EAVMP5tQnXtHnfFhl+ip3LjNjkG6Ih
	uJtzOQH0peEc6VnkvP3nsad/o6kl55ENuo9Ct1H7NFsOJmg+9D03ucPn5eGqOJ+/4fSlqHsIArX
	YIz9R10D9BtXrAAmHtdnrSMR8qtC3Itj33lvX8kBFfNbZr/8tMElgj/JSZaAbHHfZJ5f3DrcSX7
	FvtMy1XYUGzcBoxCFytMhb2si3VfdSY6CJr9VXRFqqCI+Aoqua9lVzdRCcHdGTesrcO377ST93r
	cKIRdYKVJbP88XbjrAF8uGC0FYu59u/oj6kNQDqY9X77iKyq1d0WmIkp
X-Received: by 2002:a05:7300:8804:b0:386:8bd2:da2c with SMTP id 5a478bee46e88-38751fc5ff1mr1327725eec.2.1796363099785;
        Thu, 03 Dec 2026 21:44:59 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm3965523eec.4.2026.12.03.21.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:44:59 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	syzbot+c2e012bd497ee37068b0@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: Re: [PATCH net-next] net: use RCU_INIT_POINTER() to clear sk->sk_wq in sock_orphan()
Date: Fri,  4 Dec 2026 05:44:48 +0000
Message-ID: <20261204054449.1885360-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179632111980.3146.9699155298810510139@kernel.org>
References: <20261202180315.4144359-1-zhangjiayi1014@gmail.com> <179632111980.3146.9699155298810510139@kernel.org>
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

The Medium issue is right: this patch does not change the
SOCK_DEAD / SOCK_FASYNC pair under the same syzbot title, so it should
not close that report. I will send v2 with Reported-by:/Closes:
replaced by Link:. The code does not change.

pw-bot: cr
