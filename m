Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312381;
	b=U/xH7CWC4rwyH8xxjGHtA7IlWKyXR4gFaX5e7pMg7kA5fhmJhqvVHYBflNWgw72R+etN
	 7KVDTYzD7tTfyeG6vRmAMtitV6h7pfLHj/jEx1Bl87hm7FMZjyGLIhPRtQv7628oBTUGg
	 StRtRIe1mXgGLTPYn+A8obUt2HHbtAXJWqL1g9kHmPPDiln8lGe/nzHlpO9/VrOthaw3B
	 UEAt9Xwd9jCzcFKOJMsvYI+5wHxt4bt7aUKioXAMQi8cypMthaDspQsYJ71WTEWIs3PCQ
	 tsrH2TpmgEfithvXSW74jIaca+jQLS7XQYY3oFJUnWA4O+431uz4r6VHHwII8Mjr/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
	b=uacH8BY4zsw7zXaHYicBRY6Q2UfFknTd7kdIh/0NetB92IPjTPJXtXOuHS1ri3O6ru/v
	 KQMhhRxezJ2c2d+jfRWbnsZFJ3je3NN3BFwNQdX4Vnw4Ybf/xRHD1zTEOjBDYXjyIWmQ9
	 oCu0YZ74w4X0kOcWYKebG09BnDgGsq9Cw4lZxESL9YV7qE9wxllSETiloAQi6zG4vcVBO
	 6p7XYfscYvstmwZI9E4ZAmT6cYrRhN+G/mF/nmV6vxBh+bBU3eGVcbwxXkinLVSSjWKNG
	 0yWiH1KbHx4G95JCy/JDNX5u0pqmyWZ07v/ikCF5gASjd1QSm+ENuavJrVlSjohv6mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C14606A32D
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b563e5cbc3so665107c88.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 07:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312381; x=1796917181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=AAyIST2XrDrB1XbEULalazBmFrTx2h8Mw4/nW1GLBGPcPLx6WPmCnw2HfZxm7uOTMx
         vR609MMvogTk+NqwiSTHtOKftOCStOet/dqVFZIWJ1XMKnMtPzFE2X4BBj3Wa9WYosJB
         RZpOp/9UvSrjDZPSZ5tuWkHTCIwa4tpy0dz6Z//u7Xz55aEBYkNz20RyENgIDqvtLYpE
         IAUtQ5AX8VBWukpwObqZNWXrqEqZIx7oYVPtW82Wwhpl0uhgVkEX9Y8Ov3sRfD4hJy+H
         wPIYlMTnPZ0v6KyfSwdg0MyK1uT6serYN0Pae70TzrB8GHQaoc0xFew0CmHhEqUp7Cu9
         7exw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312381; x=1796917181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=VUVe57TP30ZYWnWaniUraNhYRpqTfTv5VRY9mbFWxLgT3RV5XXf4DX1XUDN2wRU6/H
         c5oni6JE+Mw2hWBhQnOQL2XgMF/o1PfuVFo9URDKhdXqKQFIHE7H8nCIW5XR5Hmz++2E
         bAEnKRaaTf7wZmNK/Xpi0qTc1auQOvjxJ9HeL0waSbz+d87BdbHCaBbjQkTAUrXhDDKb
         61R6e6FTKZNQJDhEHPS+iVrz+fmRYmD+Cc+JfX293c6Y29Iyr290MJuJJZQXuMmEr0L9
         t22eEao1sKeYMhzt/OJphE9xD7chwDMVXL5Cy9JSe5RoOKMAiy+wZfAaKUxQbk3GQ4WT
         upfQ==
X-Forwarded-Encrypted: i=1; AL+hErEmWuzHfjp55zENpeyNKlqOwH1ZXgL0zdHWe2Vi1A6bpAaHFWAICB98iA4XrJsihgo32d7fg0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tl1iVf5kWY1vjpvzoIL5CwUX4i8qssrY2sOIn832m+wjpXxWx
	k+C5Glr6P9X4KIxg35jUyKNYe25AWnc3keFm6WoBvMQLJqm7TSxFOuKB
X-Gm-Gg: AZFdTZdUlVPJPUUuKKJOsZbCDCTFNs33BRIhVoIfdU3ZM3ligrOON4V9/8SLcEfq1VF
	XWWOX5ivkfi1dpXs3uAC/87Dcxm6dbuOhdZx5TuesMqX5rELk7Ii3wJNVMWyIKG/iA9IdTIq+C4
	yhgshb3G9EIgxdgdmwRNf2Kp5M+z9BrGxMa7Ox5ZE53vacPdRuYkj9Nuc3YimU47VuiVN2HSdnF
	ZCFr3SUIX3w89RjViVb5WymSDTebfgpsikRYdr5/OsV+2ibWpzA21ALEyR0HBEpbCXr1wRmPfRl
	kUZmfBLllZz5C91AF1rTLeRLSh2W9Lml4m6oeyfQ64HPxZNIK/17Qr4JzvIoRmU2GCDFCucmgrh
	xr1jktaUPDgLC2HSQJJxSMUBJb5FTFUm1M5t5a/h5HcmXC70sCmMJCJhnDHgRkjp6nmv3C3rFUS
	I6STd/tQ9melDNyLJjHWeLiW1deybuVKLNMadS222SXnOFOtZfxozEoJig3wccwXaC1QgwyCOpW
	vUxRVQbynxP55B/GayiEiFFgVAo78PGVkceHv+g8pDihK8/sxkCK1Ur2Syx6xD1/64MmPN4qTMh
	5A5vIVLl9bWWQmH8WM88ZiwqAB2PqCXwsdk5RfAbS+i+URY7+9eMZQOGqt5fXiCGuQ9bjkMBl99
	ddIIla0+i8VNf92Aj41qUW1l0i34e8/aaGYtKdR0=
X-Received: by 2002:a05:7022:294:20b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b5ced718a2mr1943770c88.9.1796312380439;
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 2/4] net/smc: check the ADD_LINK_CONT send result in the server rkey exchange
Date: Thu,  3 Dec 2026 12:35:12 -0300
Message-ID: <20261203153514.1440337-3-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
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

smc_llc_cli_rkey_exchange() checks what smc_llc_add_link_cont() returns
and leaves the loop when the send fails:

	rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
				   &buf_lst, &buf_pos);
	if (rc)
		break;

smc_llc_srv_rkey_exchange() discards it and goes on to wait for a reply
to a message that was never transmitted, so the round can only end in
the wait timing out. Make the server side behave like the client side.

This is independent of the bounding in the previous patch and can be
dropped or deferred without affecting it.

This patch was written with the help of an AI coding assistant (Claude).

Fixes: 57b499242cb8 ("net/smc: rkey processing for a new link as SMC
server")

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_llc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index 818dd84e720f..e41011d19b73 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1400,8 +1400,10 @@ static int smc_llc_srv_rkey_exchange(struct smc_link *link,
 		if (timeo > SMC_LLC_WAIT_TIME)
 			timeo = SMC_LLC_WAIT_TIME;
 
-		smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
-				      &buf_lst, &buf_pos);
+		rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
+					   &buf_lst, &buf_pos);
+		if (rc)
+			goto out;
 		qentry = smc_llc_wait(lgr, link, timeo, SMC_LLC_ADD_LINK_CONT);
 		if (!qentry) {
 			rc = -ETIMEDOUT;
-- 
2.43.0

