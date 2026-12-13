Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183896;
	b=geGZJRvzQtBCQ3qDHIoy54VuozFYqev5so+wjBOb1ojEJC4daUeIpqQ2qbDH3XhZpn/J
	 ui3yQzShgoABapWd9ydz5TDR1CDfk5XL3RsuakEfV64isH0E7x7pKBZ38TTZkdDfp0/yz
	 LOOut1v6fz6D3nY0qiCIwX2PVAZ1YrU1UP86umT1QGmuRYrHCBtIxR+Oxr4jmeWUfs+LO
	 qBwWeyw8S5BvfOnJFXiYl4FkfcPOuiNNrF/9McU+4dhfMukoDFTMIJ8SqezDgNI5/IwK3
	 PN8KsSpPlvZn4nI1iMGa6OQT39Dx2M/YqqfOUQxUftDvNs5MzUAgipZJLaAMxIrYiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tJFKdxsfXHP/HRgWShOdVAYLEjIEdDLxtJAPLopc5/U=;
	b=Rvoi8EksyAfFtygyR7UEQIU6RnNuhvj0XQ8O7b7CV94LTIZjIWtIJyY3HFEIngaBZT7q
	 U69Oy8M5uBWbp4QSy1a/6t6f4zvLQbDPPwHVimhRTgzWktYUJ6wxaXKonLpF551uBGv4r
	 NtOD0O9T5/Y8pK40lALAwb5cf3dwkmZAExcpQcuNdW+cD8b1s+qJRfHWv4fgfCBtRsCx9
	 p8UjbTBWBH9DurjFXf7egBkPpvOG+GbfMnGrKOT0sYQ2LgsKgecqtpGwhFFQpl5/h18dH
	 0HHzQi2CNwv1TxbM2++xMhyOnWCinvaw8nCFAepg+l9YozDGFkTkVyYxIxKrcJGaWsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bx9KjOBS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73ECD606A31D
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 17:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73ECD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bx9KjOBS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f037bc348dso20897385ad.0
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 09:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797183894; x=1797788694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tJFKdxsfXHP/HRgWShOdVAYLEjIEdDLxtJAPLopc5/U=;
        b=bx9KjOBStl1YcjDqAC1CETBsajrn5tt3L9SPcAxnhCEEv/xdmfn9IhyIDI+kxj7111
         uIV2t0PFudexm/XXxmbZALXas8kVS1gACaXke8xMl4CoJMRtQ2HM9U8/Bdt2RdcQCtxc
         0ERi2JYIrJ/S5HvmGOToYzMUEADv64J5TGhIcPSqUrxo0R4E5lJZhFlAxc23BCX61bQ/
         F5vhHT6/bLhBpweUR7Oylz/mFGPWFRYAhshG/69gPjUmBVWa2/w69iymE9mm2NFqrTox
         flb2dUPEqYyF0xMc6iFzVCVZLyjDbBqP1+rZpDG0ZValBsLnztNHKSerUvKZFDiXpBYE
         TTEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797183894; x=1797788694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tJFKdxsfXHP/HRgWShOdVAYLEjIEdDLxtJAPLopc5/U=;
        b=p+TVh+iBd3tRCnAq9TGi3r6jaLmjPd6JdC04yK3Vu6Jgs49+aCgWupiMPbp/FnrK0p
         qNVyjSOfFras3llTBP5NCJXmTzNnoH2FZShviYyg7iZXG8Zx4ZW5HWI+M1ig5nzlfqWI
         jnyxohs5fbuE9PoKvfoMjnfILfU69m6Ke6C2La9b4H+0Je3haMZplgYi/l2oHO+duVBI
         x1lJmns0mg28vnyuH0XVnqM0992sI5aPbex8ZCqpSWn2kFy8fWvvmbHIbE9KRbK7q4d/
         wZIXpUF4mVN9J0Tm6fi1FiCtgv6W2K4XjClEyWXbXoGEz6lM/7Y49Dohbcr+8hWvcKmV
         6n5A==
X-Gm-Message-State: AB4q+uGT+m+6+Uu4z/F4FFc57fCYNY441d0/RSjgURzYAzAH76ul3LZm
	ylJd3dK6fI5aE0G4c6Fe3PS3fPbQ8Ev08dj+ni7Nm/kjLQ86oOJkX/N+4ZTGpNVIe3A97OL85Y1
	NtWio
X-Gm-Gg: AZFdTZcPqVHI38h73QOMoUcaSjcH3949+mvCB6H6zsyRTuDLlrF+uXOfJNZpHzFmKEz
	pqTbZfepgG5ZGiRE+cMMMH0FvkhILB7bgurpcpZ18f9xFsy/C699OSP6J+0syCdouzR6w+39qcy
	+8Ba7CBMfM28BqgEjC79dzItM/m6mxbVBMNghV9jJByEIfz6tiZwLB3+FRcKyn93fSKmM/3+epe
	BBNOyBLJXFf4qjxOSnOBWiG9jZHtF4ibvqY3MmTw2pjiBSjI4TxrBfhEgF+SjqiQNpn9xQ0dACa
	8nFNFlV9Wk/1kSWuONhg7SsiwPcvJPTIMV/FL+yyWvjxDgERLZGaSPsVLSjwmn/OFUVjqRF539J
	F6vXZNd3bgDaUEKQfGcl8d7yTkxrhQ5ZSEeLBIFubp8H2prNy10rhDyI/KquHSgVaUlMObWegTI
	vbImHdhcyE4TPEVmRXGnjcYP29jEaR6KQbeP0mwQbowxuL2+r8gXpxYf1OsXN2Wmc5R5pZjUdp5
	dFhp0joTtaAfcgD2wbOU4zlNqcODbZe6wwS3OOPbUr1vYLHdjea02/nbUy60qeEFneY5vdVe79/
	gH+HNa0ijHORwpd0fjcqNW9eJvXRise9SArJMtv3LSlS3oolZalxJbwtAW3FW2A5Lfic
X-Received: by 2002:a17:90b:394d:b0:3b4:1336:4f6b with SMTP id 98e67ed59e1d1-3b8e063abf8mr3453760a91.33.1797183894212;
        Sun, 13 Dec 2026 09:44:54 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm12419591a91.7.2026.12.13.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:44:53 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip xfrm: do not send uninitialized stack in deleteall
Date: Sun, 13 Dec 2026 09:44:29 -0800
Message-ID: <20261213174448.577546-1-stephen@networkplumber.org>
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

Both deleteall callbacks build each delete request in an uninitialized
stack buffer and assign the fields one at a time. nlmsg_pid and the
tail padding of xfrm_usersa_id and xfrm_userpolicy_id are never
written, so those bytes go on the wire. The kernel ignores them, but
an nlmon device in the namespace sees them.

Zero the header and id before filling them in. The padding zeroing in
addattr_l() does not cover this: both attributes here are already
RTA aligned, so it has nothing to clear.

Reported-by: Anthropic OSS scanner (ANT-2026-T16LIA0S)
Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/xfrm_policy.c | 1 +
 ip/xfrm_state.c  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/ip/xfrm_policy.c b/ip/xfrm_policy.c
index ce869b4a..acdf0aa4 100644
--- a/ip/xfrm_policy.c
+++ b/ip/xfrm_policy.c
@@ -774,6 +774,7 @@ static int xfrm_policy_keep(struct nlmsghdr *n, void *arg)
 		return 0;
 
 	new_n = (struct nlmsghdr *)(xb->buf + xb->offset);
+	memset(new_n, 0, NLMSG_LENGTH(sizeof(*xpid)));
 	new_n->nlmsg_len = NLMSG_LENGTH(sizeof(*xpid));
 	new_n->nlmsg_flags = NLM_F_REQUEST;
 	new_n->nlmsg_type = XFRM_MSG_DELPOLICY;
diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
index 7befaeb4..fee6eaf9 100644
--- a/ip/xfrm_state.c
+++ b/ip/xfrm_state.c
@@ -1186,6 +1186,7 @@ static int xfrm_state_keep(struct nlmsghdr *n, void *arg)
 		return 0;
 
 	new_n = (struct nlmsghdr *)(xb->buf + xb->offset);
+	memset(new_n, 0, NLMSG_LENGTH(sizeof(*xsid)));
 	new_n->nlmsg_len = NLMSG_LENGTH(sizeof(*xsid));
 	new_n->nlmsg_flags = NLM_F_REQUEST;
 	new_n->nlmsg_type = XFRM_MSG_DELSA;
-- 
2.53.0

