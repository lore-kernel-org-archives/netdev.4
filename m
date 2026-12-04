Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368060;
	b=NYNxQJIFmXK3RFDah/yAsK8A36GfBtOmgsYIiXMhszVjGqrT4HbFvY8eoIeryEgWOEaz
	 vzmNqo2V3S/PtTr7X2J5tOGWwcHwovS14SqwqNZBXmUjMJ2LRcyUU7kFd4TQT6l/dj8z8
	 np+yA1aqARK65Rt4qh2fvWJg8hsHopmINUcsA5aJ1cs5p5nLzHnwGgtME/EvZko+MnC00
	 8N7C55+r7znYB4SDLoG6GTrwA9F+y+VO7gZ7VSJPdrDojVJB1yfN62YQG0GiPK7BkKoHb
	 RTIEcJxrMuRp8+6KLhGthaqCrM6QGltuw6nra+ac+LYdGelwvr2gLGv0U2rneIl62Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
	b=qzvEAXmor0WG2YKno193fNoSGFZyTKhjzH2I9fZmVNcHhFVAB5lI6Z0BWIm2rKjL9kw/
	 7PHK8ye/qq4/xIio6txZojFAmITUgS711dUMFICNTMikZEbSdkIxz5ZMgwsJsSjzAZpt/
	 vz09OwCoOpprSw9nI/etk2Z1lgzjWSmv3+TdmJGKdYvo4x1XjEWguVfnflwl+beUpI/YK
	 fbq/qa9OQEbvhEARyK05PIs3GYJP30DrhqOzRyZTKY82z9g+139cbGVJ4tYWKgwLeKDzg
	 x9+Yk/al/dl16pDqpWp7ADHb6C/uqGZqK1tk9zuz6sev59yoTP+JGOYfBF5Nxv360SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiJRieDz;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A2E606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 07:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OiJRieDz
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b3fa8df5c4so283562a91.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 23:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368059; x=1796972859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
        b=OiJRieDzLMhvzWVrsGLjCshwfw30+0OpAGDXxyng7PGioAy/IwzZX8uRiGP79W3HuQ
         t8UnQFSuwgJc0OBjW9A0mHhmd9sGDy6h/gDHFvkRc5kcgpIfap/viPoiVMaa0LHtVKoG
         DcbXD13Othxr9R3NrHKtAT1tjWemPSFiK69JyzB5mqt/rZkGDbinuvIkOR0F5Q2f55kZ
         lSYBIA6rkOCKnyTyIAfyLI8nVCh5QjPoB8jsWwF76NVjWDlccFsCUzDgBbFq6Z7oY8cw
         RAbTgiGUTU/M1iDO/SIxkoG/0mib7/4HfaDaAXi8k+8Yzotp48mVwqbGZ6b3FcRHozIi
         M/pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368059; x=1796972859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4SntM4v7Do75udkpQx69fKDlkAQgwtSosAsYGmLEzk=;
        b=gIt+hRB3/nz1dkVYyK6QfT/GVEbqw8Y7/bl+7FMwN2j61CM+ziXXwbqxNLOYNebkEu
         /zrm2EaGNQuW93AC2VIf7TnmT9o42cMG19vXDZMhMEVU7ZloR56AlgZ7FVmNSnwwSa2o
         HtU3WEW1cMfKPWiEANi/4Qo/PCMoH2RnLmAKIe9dprte7+Bq3qYRBdbUmnO5oZHYVwKO
         xmRixtl9QG//ESWBwJw5CQfov6M3rD10Beyuo5VNyFZ/ooa6yJ/VR3D/8rBMD3b8ApNu
         lGEHJWaoIAv53cJjRGpMQCvfpzOEuJjTmmOZj+K/S8rocMftuUc5LMnckg3HGbLYeaRr
         Mc6A==
X-Forwarded-Encrypted: i=1; AL+hErHix7DA+trZ/xwxEw3M38vm5XEGWakJG0BP8vnCKgCFEuhOR4dgJB4zptpE8p/o9x//Sp3bQQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9N5aHbN2J4MAr3PzFAvhAdmCwIgYSAlYVrbxQYllew5Dzg3X+/
	gG2sxOuvSIe/dd8E6X+AnD6n7/EiXY88hx4Tw83QwLOEQ/mgLMr9LA0rbh+cS1h8Fqc=
X-Gm-Gg: AZFdTZdCeDewPmIUuZ8AHRYZXAKPxuekb8PqQUNEqYZ3/uBxXOpbRWfj4dUfdsPqjo6
	PHlsN+/9XpSE31sYqkFqacLMP12tJzfvci4sDHbH9dMxJRIFSA2Z42wg2M/fAkwhsVtjCDL/svh
	krFnKAO2fIBUaU35W/zH/7QcpsCJnr2wtxqUZ8QDvttF7LjDe+dJr4W4qlJX5MPZHf/nYJGaPjD
	GGkH6K3ZFsJzBI+T6ouLrDUsSn37wIM5crISC1TH4vP9dWHxxP/RuaptdS9g/N51PFNq4nmbx62
	GvWbfFTUnykguo9Y596kjm3vsB4VIQikzxSgWHQQnzEtcKVEXocqDiec3KM6vkE5KkuOWnm2Rvu
	vHfKD83Vf4PFpIX83qfszaxtBfv3aeSTtJJWTiOxp5wPleUYntmTtugAZXuuSorOO1QPpMehA37
	FewHTwbBow/RDp1099GF34SQRc8mrxd85kRZN0dwpcQppZEFhPaog7twiu/IUVEnqumsqX6wtaQ
	FdlMki8Oy14YK3OKxCHk/Qsfqeyy0RFlr5PBAxqBF5Wb7qzD6mnqvLDhAnJG28MwjvsuI/+cfKw
	IxEahFGq0NTuH259zMPKKpTfBG0oHM8qMiNIXAbFzu/4Jrls+9Oum84mzX1KufU8fk4sQZpPbCq
	LQ0wr58iXS2/u/c47qb7gNHgl3tdN+aJeadguojUe
X-Received: by 2002:a17:90b:2f4c:b0:3b5:8f72:e47d with SMTP id 98e67ed59e1d1-3b5e06a232bmr1010156a91.48.1796368059071;
        Thu, 03 Dec 2026 23:07:39 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm7860172a91.5.2026.12.03.23.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:07:38 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: socketcan@hartkopp.net,
	mkl@pengutronix.de
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v2] can: gw: reject frame format changes in UID updates
Date: Fri,  4 Dec 2026 07:07:26 +0000
Message-ID: <20261204070726.53955-1-dennylin0707@gmail.com>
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

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags, while cgw_parse_attr() selects
modification functions using the flags supplied with the update. A
request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

Require all flags to match when updating a job by UID. Changes to the
other flags are equally ineffective because the job keeps its original
settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v2:
- Reject changes to all flags, as suggested by Oliver Hartkopp.

 net/can/gw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..14fa2e5ef505c 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,8 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

