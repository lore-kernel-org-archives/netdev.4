Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689980;
	b=YVN1u6DpJg4vEi2bpKskfNTosXm7kcIxnKXy4i/U5ikZQh/4Nh8GIjx0/8T4ZyHrS4mB
	 4LnVnI77jATtv/q0V22ShvGeEizsVXxmpqRn8BGuDPg9BBJhjU4mAPKDi30U0axTe5Nd5
	 biKBcp07wgd6QIJpIyQ/2bSxco0UixkkeUBmfk12WLBVKrhHqkbNLD/5LdGFTsGqlPH6x
	 6AysZHTF0SOF97+opRsuLEp2npcfK9gkz35LGVg7bTMyDYgTXbyLd7pi0SFD310p2gSsX
	 aEyVMCpgB637EG5s/yBvvBrgKal6HMbTfXICN0FgNcriJ1I+XPtvrV4YjfyOVNcXk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqL8HXAq2G3S2okuekjX2gXGbw5iYohNJiJGl1Vl39o=;
	b=KvGfJn7IPZNiXJiqKh0o73nLODoFKtPuyoOZiYVaeH+6MA1Ujl3dbr5+PAOClxbZLmVy
	 Tp5eMP63MRtRu2sonbL2cwkaIP4o5wW7N75HGAeKAD0zsvwecFPASFrm7q1Ig95i3vQgs
	 st1MNYpX3pcQ2iM1iFgT0gXVA5UcS1pOazDo+X1Vx/y80AXFXSg9Tr1W42LZVfs4RTleF
	 AFL22lMhy25jCDMhk94AaMhyNbBvB/0HffQk2dNM4gleVID/r4WsaW6j3VMND6I6y+U/3
	 Zg7q1xc/DmoXmze+8AyEsey/vs6Zoaq37VBrF3Vu1k0yXXXFjonUrs5/KhxkuNQewUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=im5opIsx;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B009606A69A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 00:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B009606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=im5opIsx
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so4188635c88.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 16:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796689973; x=1797294773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uqL8HXAq2G3S2okuekjX2gXGbw5iYohNJiJGl1Vl39o=;
        b=im5opIsxzVUTHzCFyfsCuWsoRM0jhL4u+BG6wSnHZ6oEEv4v3qPyQW5cbuExlaH4LS
         DXOMY6RrENEMYN2G9RY+b3oyqj2ktEZvNWOuMmxZByUjlv4LN3pk06tUPxY2y1LPkBJ1
         kK6+4MncXrWr4thCnPt2nsA+Jdk/i7JzUlR+uepmgZuNC2ZMp4lLOZT2Pbdwk/rCxDYl
         7kNDBdciC3eNycohTV3yMBDHWNWPs6xJo8qmyNgDGp5p9pITyiG14MhVqnH9ryaC7x74
         aohiz5pQ9eXFJM/T1lbTiENy2oeMQaDTsSDeTCjA0gZIQryfqduCyfY7+YZ/eqlwcplg
         Stkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796689973; x=1797294773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uqL8HXAq2G3S2okuekjX2gXGbw5iYohNJiJGl1Vl39o=;
        b=HB6gmlrQey0MuS5a2qV9zYwUWbS3MBzDUvta7f9i68mISVn8Qm6LStqfWbGup37g8Q
         ps5Ogp0xhTPdCyY8mRG+LaRdgm3eKYcg10V3l2T0hT9JxqqgLa+aI0BMR1rqaAQ83F+e
         GBWNk4qBMpjTEXx1rns/BSROMOhSPBZ2nEo2GOlogXGO5CvoRdcNw3jEc8SZVzU4KRPa
         gkOykTpoXRXmq5F1evTV6cU9mm5vGhRd0f5A+x/sNcW6Pw+1TwwqNfnH6CQbQxUdPVXH
         rJUiGg4j+By7lmWtg1S71i5JcQrNWvF9tXCUg/qAuzDm6M7tU9k6BBj4Ulgv6h01hKLY
         eQPw==
X-Gm-Message-State: APuU4Z9jIFcCJiXCgvzOgCX3CxglLACLB1v2qRVXz7Kn7amWdTeu1vrT
	j68nfXQ/ky9bf0z3J2Z6NAqLQP3Va6hX5VjeGxBIme9u4mBlb3AR/n6IF42oNBxQu30=
X-Gm-Gg: AZFdTZf1P8iJw0+H/Yq4cbIZ6kAP5h+kpXFEhESuugIIyJjqqoTEpxu5VpocbQ2vRgL
	eW4WZcCrmGlUYYsaiJMPaa93eo7pLoIf4O2C7lKlDQhYNxuZ3nWymZKLDgM/TTsbEqyUMX8deBR
	hat1ByRlBZRu2Qiyx/JG1w7PXRtACWxftvPVmft6+qlpOBIE2Q56PYdNrzqNGzYjn/fCg16u1kC
	pRLHaLB/s//8tWmJAf24CcaASX8PhOuL3OOz7ucn9NVbZnTBAMexoABvtneglyueXr/G54lJzkO
	4pRATN+gfu2Rt1NgtMiTAQ/tA7LuuiesdeKGVKncqPAH5SvvLOdRvjFZ+mujtlAScHV1tB7FX4V
	0pcxSlqG/K2NOvAsIb5GmpHna3RIAuEfvE5HS14Go5qExAzOzqFA8d6eLEmjlo1qK0YFvIIwKXR
	qM2796rHoAyCcUAAOk++P/ToKw7HTTOHAdNeKpI7KgR6iJ/VD2/MX7AeHyWBWA5zTpU8ggPo6UP
	8MhAjrRq0anW3KBq9VvhrRT4KzKssilV2HWW6jFPqIwN+XyeUINE09ciQiCM3o8hgYkhBnCe9pW
	QBUXSDYBX68B2c7IsCRhSecoQ+f+QHUuSjxyVq9QiMyICgdbSXAFElk0/kXoowJkEDSU5BZ7Eij
	HMBFpr5V+hhEuh+wjdTQLEyJz6H3UJbFk3MlOgUWYhi5uz7D01lU5o7/J62p2TuTsrekylp7hhK
	+Dfsm5/NQitPhsWLXmRg==
X-Received: by 2002:a05:701a:c9d0:10b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b5d7114b22mr10917674c88.36.1796689973321;
        Mon, 07 Dec 2026 16:32:53 -0800 (PST)
Received: from Mac.net (198-27-228-154.fiber.dynamic.sonic.net. [198.27.228.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm39761061c88.4.2026.12.07.16.32.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 16:32:52 -0800 (PST)
From: Ahmad Byagowi <ahmadexp@gmail.com>
To: netdev@vger.kernel.org
Cc: richardcochran@gmail.com,
	horms@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	vadim.fedorenko@linux.dev,
	andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	milena.olech@intel.com
Subject: [PATCH net v8 7/8] ptp: ocp: correct the ART 10 MHz input selector frequency
Date: Mon,  7 Dec 2026 16:32:40 -0800
Message-ID: <20261208003241.28083-8-ahmadexp@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208003241.28083-1-ahmadexp@gmail.com>
References: <20261208003241.28083-1-ahmadexp@gmail.com>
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

The ART input selector named 10Mhz is recorded as 1 MHz although
the pin advertises 10 MHz. Use 10 MHz so DPLL input requests and
readback agree with the selector. A source-derived test checks
the ART accessor and its fixed-pin default without hardware.

Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>
---
 drivers/ptp/ptp_ocp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ptp/ptp_ocp.c b/drivers/ptp/ptp_ocp.c
index f10fe161a74ba..734e14b98eaa7 100644
--- a/drivers/ptp/ptp_ocp.c
+++ b/drivers/ptp/ptp_ocp.c
@@ -1386,7 +1386,7 @@ static const struct ocp_selector ptp_ocp_sma_out[] = {
 
 static const struct ocp_selector ptp_ocp_art_sma_in[] = {
 	{ .name = "PPS1",	.value = 0x0001,  .frequency = 1 },
-	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 1000000 },
+	{ .name = "10Mhz",	.value = 0x0008,  .frequency = 10000000 },
 	{ }
 };
 
