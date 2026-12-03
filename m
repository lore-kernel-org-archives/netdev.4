Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265034;
	b=RhSDu1j98GRYG9DAGO8rOksAeQ5dtSyt6QIjqDapcPvZx3vckJ2goo01nqOC3RAGC/Oz
	 WM6Vm78x+KsUKIOJBZoXPZPTd5cudE6lEfREL3AzaxSbZyxf3C5+GYHJqsLFAfpFzfqA9
	 LgzaDGQT2Ivx8RRa5SpXcQRx+HsYEMXbLApyeGbfRyHrAKfWlSqaZmq6tyN6rFK1peKzx
	 psFOdY9CLCBkpdcajW5JDBkBBpVOB+TsYrOJSFrsCmgyWf6FFC4TLEVtVrDLqFTZuZsyV
	 mWk1jzmZO83kMPOXBsNkpv+SQssAyKLx9DLtUCmLJ6qnSjI/NLGpuPiQ/dBPzuMDjLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
	b=VIdsS35yw/b17OFA6QxtTTeEmAASmhga8FKh7zv0+JmcRLFiFP+i4sdNiBEAOCUEyS51
	 ogbxfy3UUhZpGWWDwZ9ddM4I+bU3p1Vv6akKwZINSk3nUnH3kIbejQZvSWd5XjlzfYxZT
	 41pwOwNtzdmwsSUeoGR7ny8Htf4NjFQvDg8RjbtogDxFbc/FmFmB/kQHEoFd91jCA3jCq
	 i+9pf6otN5iKZsY1rh7b8ggbc9KIkIheuNCulrHHd+cti7g52onAxzbLuCuqcxrlR77yW
	 QO5EQlvuSGzIoLjz7NlLARvbStMBeyGhTi9waTcLLZ+zTj2oH4e93Q3jwV53I38fALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1KQksTY;
	arc=none smtp.remote-ip=209.85.215.193
Received: from mail-pg1-f193.google.com (mail-pg1-f193.google.com [209.85.215.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430E9606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 02:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430E9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1KQksTY
Received: by mail-pg1-f193.google.com with SMTP id 41be03b00d2f7-cdeaf4ea5e0so199111a12.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 18:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265033; x=1796869833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
        b=a1KQksTYBg7g8q/Fy2PAH5D+OvMSY7eq2i1NKXjs5umXnPmlNxc3iU8MJSjQl1S+lo
         PpvjtCpEZ5BLcVouYNdRtYy19rcOVSywM261T0BnIzVBo10HSZvlFlX1vJtK7aJ9kt8L
         cVerXxOBqzUJvD3YthB8XBnMmqH11clHkX7zlI7BR5OiM7oe/gh1hKL4wQG4RmFeO0N6
         Cd+haQaFIbPtKu/7sQFIS3dLiOZiE6nJ/eyaTo73FHWjXmYld+JkUXrLuWM3vHFWWiYM
         XQaHrg0HrH8DkQi5QLTo5uUJ0kk1C7kCjEhkzCRnFDh3yB4Hj2qrl1QqgTmd8DC6JsFG
         +wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265033; x=1796869833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLMmGjgJ4MiheTdShVOx2bOwieIlGi8y4ru/BtKfC7o=;
        b=RgIpTIerFbo+G9PqVfC6Cj0cMPoTi/QQaEmKRm23BGFTQ8rfAm4VBpOQRGjgBkdfZ2
         xGyq2jo7Rj/wvXN9iL2Rp4sTkIwaosRcHhKcPyQttTEAgo0ooXKE3Q+cG5KKcHRnEBQs
         XmluZwbsANiKtkiTVz/7dBB5nsrB38paH7xX94YI+Qu2715HIGez1Q8X2wEtAUNRxCbc
         GORATpgD5gIvp3ZkbiQhdgixmGgIYRw98j/xSthUHzSquYXob7uyEVBF7ZxaSD6phBog
         sp1cFJMiu7Y6ULp8ZQRJ+frFxzrJpRJ++M5QQnhkP4M4nxaH3580xeOo0LPBzgV7oEhA
         zVBg==
X-Forwarded-Encrypted: i=1; AL+hErH1rAcG97+AjNSLTz/TMlm084mamJwBOH7vWnalbD4VbQbCwDlX4i3m3S6uSiSYbSZnazsN2UA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vvyJPI4E1xia3evO3iz7V3Jnzv+ENgGyKC0321sONCV7PD3t5
	QjCzPMxdFaP3uJD0CM83UrbKN2kHx5CgJsfvxuFXEADEMhS9Q7mSh4b0hhSOdtEeTUTFOg==
X-Gm-Gg: AZFdTZev/iVbCCDGUvJqSGzOq3v2RuDRzfMJ+go5M4AFlaXGqpdD8qq96qRjKqeTCOn
	V7ekuSSBLtHVBtLsFrvlAj7sVIEfGk2EK497QIzJ2T0eiKf9DXPNuorZGdxnlwwy5+DxvqRK5CR
	XdF6I73X5+2ZPIoDJP75yZsKFSxjBmnfJbXDe2ZTXGdh6IreUhaWh2V2t4+TXU6VZmQk+o6Hhjg
	RNxfIXnGKXpimdBYXtXQjXFIeairZUUmkQ2QlUTCdo/ga0YQ/X2WlrqwnzLq8tpxQ7QzqqFl+bp
	cB87iIOyrJ2VMmIgBRpTg22dayC8hUyNhjLWMovy07Bn2Tj1lfzHMPMZlcyprQF7JA0sqwgOlaJ
	0GEBpqoWa+7YyHd1YBcM24EnvnJoXpGoPYWdnFSZ8rqr2YpwtbN+SnIbNKH3eMkMYQbWnbU3k10
	IZi9GJ1ciKhKxvFH1ui0BQlCx1tSzCZ+GkM/1HNRjMRWDlnP5nW70LMktxnVXvK0Yt+KnG1lZpm
	sNrpQEfFlQwSd+awywPJC4OXxh4gGiYdC7rDz0kLUSuSL4uuhKEky9vtiqwgOG70hdIl7y24v6t
	Sb4nmOeRjcuFaNczTzXsgrJy97HZDfGyC/d5GbMF/+toCgeJFL5zRKHyL5uAeujQr00crOhU1jF
	gsxcfiywK3xLAHrraFs2sQp4eog7Z3CYw3tITolYWNIvrwUS6j5z5jxcAwwLVD4k=
X-Received: by 2002:a17:90a:ec90:b0:3b5:438e:68f4 with SMTP id 98e67ed59e1d1-3b5cbb99a53mr502679a91.26.1796265033177;
        Wed, 02 Dec 2026 18:30:33 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cded0e3cf3bsm11428953a12.7.2026.12.02.18.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:30:32 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next] can: gw: reject frame format changes in UID updates
Date: Thu,  3 Dec 2026 02:30:18 +0000
Message-ID: <20261203023019.109-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

An existing gateway job keeps its original flags when its modifications
are replaced by a UID update. cgw_parse_attr() selects modification
functions using the flags from the update request. Changing
CGW_FLAGS_CAN_FD therefore installs CAN FD data operations on a
Classical CAN job. A CAN FD data modification can then touch 64 data
bytes on a frame that only carries 8.

Reject UID updates that change the CAN FD frame-format flag while leaving
updates to the other flags as before.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 net/can/gw.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..ff2542f388b66 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1122,8 +1122,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 			if (old_cf->uid != mod->uid)
 				continue;
 
-			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			/* interfaces, filters and frame format must be identical */
+			if (((gwj->flags ^ r->flags) & CGW_FLAGS_CAN_FD) ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

