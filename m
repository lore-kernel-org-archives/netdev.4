Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483523;
	b=fmGYUjZ5bCkIGepPyJQ5DZK8FubZ2XOAFVsJ02H90sy17JzTPKIb+rwAxwQYQneyB3WD
	 aXKYCNMqK/T9XCficmefHdxa/gBhUaufPHrhW29UXyG2uGwxGIablqnrCwNDMGvuOOPRD
	 TK4LieFPmD6HbBvN80T2xQQyLaMBFoBLUKdXdmEIVQQlaKB8B7DKUNZEbx7taW93jEf/X
	 xOOVHXuCKN2nheqZF3eRzY5TR+HjJh6ib/s9TkJuyA/NT8fFOpmGD6/jE2GXJmSp9b9kv
	 PJQy+SlFA96Po9RdsVZobDGsmwKITJ0rXpNr2a+3NJmknozpkysgEIwmrxJN9O7wVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JRxelJEglx+530A2sWwkdjM/OxPOtKpXmCYHhYPnKEk=;
	b=k/tqArb2OZtmFS25cjiCvmADNtRRCK5AWmN+YYkWobqwZVf9KQbxtV/P24BgYPw/ASdL
	 eMBv3lwECSSLEm4W5SlbQCt7DsHX93W7B+w6XL8YFcaYDJrpHWE0Xg7qIt6vKMpIIDxYQ
	 trV9b1hCHs0lUhGkc9rTJwAymeYIHD3vtaMd8nt3tTgQY70a4vAezweWDZRpVzRO2+P1t
	 5hBNuxOEBED8Mc0UmV5GQgAvQji8XaiA2HYS0tEdng5cqd8uHGyJFjTDdZ4ZcVh3HFRA0
	 Y1aeiXZBPxet8lU1CpGf673/WsAjDORRhAa3usQeyPJvhi91jvu1g5l4kJSyI/AXdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=0FBR9JQ7;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21272606A338
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 15:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21272606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=0FBR9JQ7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so2869289a12.0
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 07:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796483521; x=1797088321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JRxelJEglx+530A2sWwkdjM/OxPOtKpXmCYHhYPnKEk=;
        b=0FBR9JQ7MHdhH1Rr7iLkjuo/1B5LU6PVNjzA3g2hWv5EZneVQLBfvRgrjZMb+tXcFy
         f8mK7G7eq1MXgLZuyuMoUIuHY8AyJLrFsrNS1fQz5BMlkLVK/cG1TJ8OkcH9k4IXKFiq
         gFWQ51IzarDOwFFO831506OUryPuT8oKNIuHe+Up4jNjet4kVRFDUr5PN0uz4xHfs5v4
         ybwBV5JxTKxK88tnh0tNehAUK9I+qPBu2Hbxje8xBUv7bPiLIRBXvGZCSUqu80xF6/xE
         cmo82VjGUAF9aI+lYwDL7HFRKJIjz/0rdyFI9BrrAbKwlUnuwIP+Z1azaCgQ5yg5J5q9
         HrMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796483521; x=1797088321;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JRxelJEglx+530A2sWwkdjM/OxPOtKpXmCYHhYPnKEk=;
        b=Cm2FWvz2ZNx5QPPvLArv0IxdSzXdtE3oBC06VuasUkEs2D2NJeV2UJD4g7aNl6YOz0
         3EABCdPkDN3MkG0sfkNiu+H/FmWgxmtQA/ee/pJ8AeM1ze2FanwxMHpelY9ug6Lv2CFK
         +NL6tJbBimEGXWfEEkBDTOaC/O3QEHD8M+CoF66vrsCfEtvEQWGK7EtqVAiJLHpqBk3K
         4usEm683AwfQUiWccsb0lS2gS9cpN7lQhzDvxBICpFD+PQ8ZaEPMku5DDo5xZ9PkKii7
         dwuN8MPuP2n8FpONPzuSQVLSRVeruB5tBGwX1JLBxnMRi2YmjvSfDlPnncmuPPvfZkek
         0iaA==
X-Gm-Message-State: AB4q+uGhtOzfId0py8MmNk1G0Fkp6w1DVolxGdQBDO+DXgzke69Oyysl
	BUPpVIu29MeXkoRKHiVg43aclC9b8BoWADRvLNweWgPtYjLZYIpilK9f+kD3ij0a9vGqSRMHQAM
	h+AxlG4tA
X-Gm-Gg: AZFdTZdbie2vQxfDhXAE+sTf4vbVh5uMeg0EYMiCJhGkOCsF8SVE6uu1O+ozeFpFf8P
	yeBoxnNQVkBwdy/QETaSi9h82ZCf7TIaInldca9ef77Pcar+KxNvmpi53o7EzV0YDBRAgXSv0X3
	A3YDFWaI3EVvYAwGtTBYgBR+7jBj2Wb+33P5Dr/PaDfnTWPCtI9ZZLPYvF8rF12xbDuwIFm4lKY
	8B2PUlTlu+eaSovnPZbe1N7MI5UA9v5VRmR54CGjgdfzgjf6mpame0NwHZjANBtTvp76ySWohYm
	zeYjkHajfOAh8VUQzOjttuav+cN9UTgNe73V1z/2P7omWbzId7Cr1VO5esAeYR4Ac/C8ToTwMBe
	HRGjBWhdBtlTlofqKu5Dhd5NxgtDh6mg2scfHPOojOGthSmEvSCXoZbOCcxIdZe09+lre5H/vba
	mm+uAsYGW8vR1EttDBwtdB1fa8R9YVcI0MigMogqBENwkspr+sS29XPOvXRs45aWt6LT0Q9BIjY
	6OsuVVHRaoSgj2+Uwhbr85yreMqqf++HPBJOO+1GoChnZnTFxV/3bx2TuCAk5lILKtrmDJKlC1U
	TLG522zX0CXY2T2PxiZm+0l8J6GuwGpER4zzdndDQtWQzNg8yfFtrN54dznx0wo9TEH5y0AdJIz
	0Woo6IrvplyZL5j5GxGVy1nwdIxy7reddtxFCRffOdTfPE9zZIu+cO3xVQFaDLEqFBBHxlcg5iL
	n0SGktkktdej0+8euK6qNbnN6I0aJmXNPQJ2ILrStl33QbeVasSioA01Dy0iG+xv70SStYpn8TK
	N4IRT7+E77XXC92cM/uYPg8tADUxya3l7bzVUfaQormZE6Zg2m5uX4IAzuK7XzhoB3q3GLOLDZt
	CO8Tzt3Uo7VJjiwy80bUoPZqdF7Y8puhggHaFDAU+A==
X-Received: by 2002:a05:6402:c88e:20b0:6bb:f60d:6a50 with SMTP id 4fb4d7f45d1cf-6bc9c6b0147mr3542660a12.13.1796483521531;
        Sat, 05 Dec 2026 07:12:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc01c4c0sm1788520a12.37.2026.12.05.07.12.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:12:01 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: netdev@vger.kernel.org,
	cake@lists.bufferbloat.net,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 0/2] net/sched: sch_cake: two shaper accounting fixes
Date: Sat,  5 Dec 2026 16:11:59 +0100
Message-ID: <20261205151201.2705110-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Two fixes to how CAKE counts the length of a packet.

1/2: with autorate-ingress and the ACK filter, dropping a queued ACK
that is longer than the new one wraps the window's byte count, and the
shaper is set to tens of Gbit/s.

2/2: an SCTP GSO packet (gso_size GSO_BY_FRAGS) is charged as about
65 kB per segment when CAKE does not split it at enqueue, so the other
flows lose link time to a local SCTP sender.

Sashiko's review of my net-next CAKE series pointed at the first; the
second came up while testing that series with SCTP.

Tested in QEMU (KVM, x86_64) on net e9d78fc6741a, one module per run:
- 1/2: a scapy sender on a veth, CAKE besteffort 20kbit autorate-ingress
  ack-filter-aggressive. Without the fix the shaper rate ends at 61976
  to 69100 Mbit/s in 5 of 6 runs; with it at 275 to 276 kbit in 6 of 6.
- 2/2: CAKE besteffort 1gbit no-split-gso on a veth, a local SCTP sender
  beside iperf3 TCP, one run per SCTP message size (2000, 60000 bytes).
  Without the fix TCP gets 478/459 Mbit/s and SCTP 15.7/20.7 Mbit/s; with
  it TCP 621/479 and SCTP 351/536 Mbit/s, the link full.

I used Claude (Anthropic) to help write these patches.


Julius Bairaktaris (2):
  net/sched: sch_cake: count the arriving packet in the autorate window
  net/sched: sch_cake: charge an SCTP GSO packet by its own segments

 net/sched/sch_cake.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)


base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
-- 
2.53.0

