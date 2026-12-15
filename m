Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353472;
	b=CoasIb3PVGBSGULEaVcXMCbb28puUMDZVPPpi5czLtwuJR+6sfLRExHR3yKN/Y2w2IYC
	 IoAVSPq04gQVbJUwoKQ8EMuUnPEiEE9TCcStMRcBiGyLDJumDvMqcSeadeA2rx0zy5CFM
	 McHx8Y3G9X2kdtbEAXd0GrZm3CMB0VmFwoRzI1OYVDrmfS+YfQ5kQc4RbjliWy2ZM+eS3
	 wSU1gxrojnooQeoGa6JnYc/MDvipXCbNjOrTwitnOuoWnsX7DMolUNbGD4DKQi0Vu5Xtk
	 vtphcnBKUQgJ0OY4L1AMLaBuhK5JGBmA1df2kNk8QeRyuktJ6NFjC0LeGMueoegN/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1KPoxyO8YWH6l9CbpteC0fbDxb/Y7SFaBJ9VXXXFO68=;
	b=P3rIYpWKsVq4Unjx5FEeEn1SD3DcavD/VbHaKaPaM82cepu3UzubzrU1CE1fDkSIvdUQ
	 Cs04KfXixzTaRa4png48Zm76Zyi7+Cs/D6cyzKYwRIKslBrodWKsvTzLSZNas7ZKQb91p
	 5252dR1zB//S1L99Rds/0jU1wqJVCRcGRnVfxog6OrxmKm/jxyZ/BfZNq95rHX3+afSbp
	 qHrjxvDIY+4eBGJxnkfDiQNNU4YizUDG9q1LJRnONP/kvxPmQ1tEfLX58N2IQSCGOOFjz
	 eab6bQjuV8owJ6uvhcA8LLn2qkcaZmTkA45GQjyOnvmRCDnhwHlF7UvcGITB+4QnsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M9eNzFdK;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF903606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 16:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF903606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=M9eNzFdK
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso500841a91.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 08:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797353471; x=1797958271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1KPoxyO8YWH6l9CbpteC0fbDxb/Y7SFaBJ9VXXXFO68=;
        b=M9eNzFdK3urCtoaFviaRpop898eK3j86Hn4izQOyOzuCVBFPIUphePW7JgOvWoJchR
         wYa0+kWO9l3IW6A6gATR3CGC3qvcYmApwqvi5tSc/gQJH9P9UPpnuutzxMAzx6N3p2hJ
         evxjF6CKBqwoxg2FWdZ+MwRcLtyEBzK63kUH1GIPejSlAfs37IKksOXgj1VF4Xk85D0D
         scM6M/1YVAWYJ3HPIh6kQsYqqG/KYLjNfehKKmy46UH90Ic3FuSIuzKEcvF96EDVh7vm
         pb4U2wmK0HQpBJNA088WDmVVIRBbSLhLaT4KuMEmjVM93X3X+r/JhZWahs1LmG0FnWbt
         n1wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353471; x=1797958271;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KPoxyO8YWH6l9CbpteC0fbDxb/Y7SFaBJ9VXXXFO68=;
        b=JhZzWN+0iCT1lZNvmTd8izhfFWhsor//fQ40A5Uml8sAdDBiQkZZR7uIqGYltRxr0l
         gSrO9XaIqs93aLsnpOMXRfYWDzSl1wTCLxTf802ayzxGrrZNfAIbfBU9PJ6vH2MIjDAb
         pMP31/zlT8R8W8Q6+MQ1pSq0LO1RW7xe5xqTVI3cy6rKyBniQUp9yrmLcB/695ynifpY
         V5vWCaK1dxA+ma8BxHeC58VSDWHtxWkubBBL+DWOchAx1vkODodqzAs5snREcxKIKnRS
         oMgoSfqzLeHPRw880Gjewnsz7zH5FScMLw+CqTyF7PoQR2+iJoTN3laOPuYyECNqxbbJ
         veNw==
X-Gm-Message-State: AB4q+uHUGuGidaBrfVbn1d0PhmHjw1snfK1U8vupwPR+z61Xfn+dhAsN
	xYnr7ZLOr8lTBTRpk1xAfcydxe63C48/i4oCGM2n7L/clkdXVzKOzylbvfpNn9dWo1p8vXcjD38
	BvYnC
X-Gm-Gg: AZFdTZdtMD7qxpC2KriBUEkPI1kMKF4ZDY3/qCmWcRk6hmkJ145gblLLBjdNJmXeE/1
	2sglUOHJxRGfp5xIKG2tQhZPvOvjByW08+GcOOMgUTUDQBz8iQfiRWCZtq+EMXnahpzSvoAliHa
	UIGuMWgNVQ5lEtLnPlXp0G8FdVWL4tTTyH902yP5cy6qby/+lSMn1/zhPQ9NwDUVRRls5cWo6hy
	r4T2aYiGFpcrMCFXHV3ZmJftVn4Kih6/8/mpe7tjB6PpOjxblcKhEPFLHYWUtK8NMAguP8juezy
	kLoNPG8ma0fTQx2Zv0Yc2HD00ekmdh6eIRf6Qg8EzklDFJensDsot0J8peWCKeP5jhXqZNkikM7
	dUi02NJWllJ2f12KZEEvDtdrVazKowngHzr6eaTj4xoYfYN+So71aAONUn0sm2nBz9+h7TaJqOr
	CuXuY8sxmidqJo8bCVuP0sPt6fUsiK/ior7dzqVIBJVybggLIhsszwglOT/9bR+Uzg9EI1dCmhi
	HOtxv4GgwPFzLfBiuOunGdkGVgkSwxQS34lMxQ5GvflFAFV2aSmLGdjI31eU4R9MEAjQRblBagF
	DvU9TBqLC8xPtxboToraYLQA60iWZTJ+VqvXiDxlfgbLhb7izK/GKkR+Eg2smsLyCvtt
X-Received: by 2002:a17:90b:3d88:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b945ea4261mr129716a91.8.1797353471008;
        Tue, 15 Dec 2026 08:51:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm4986880a91.6.2026.12.15.08.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:51:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2] ip: seg6: check getpass() for failure
Date: Tue, 15 Dec 2026 08:51:08 -0800
Message-ID: <20261215165108.353259-1-stephen@networkplumber.org>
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

getpass() returns NULL on error, and the result is passed straight to
strlen(), which crashes. Report the error instead.

Note an empty secret is not an error here; the prompt offers it as the
way to delete a key.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 ip/ipseg6.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ip/ipseg6.c b/ip/ipseg6.c
index 0fd600a0..dbffc209 100644
--- a/ip/ipseg6.c
+++ b/ip/ipseg6.c
@@ -226,6 +226,11 @@ int do_seg6(int argc, char **argv)
 			}
 			opts.cmd = SEG6_CMD_SETHMAC;
 			opts.pass = getpass(HMAC_KEY_PROMPT);
+			if (opts.pass == NULL) {
+				fprintf(stderr, "Error: unable to read hmac secret: %s\n",
+					strerror(errno));
+				return -1;
+			}
 			if (strlen(opts.pass) > SEG6_HMAC_SECRET_LEN) {
 				fprintf(stderr,
 					"Error: hmac secret is longer than %d bytes\n",
-- 
2.53.0

