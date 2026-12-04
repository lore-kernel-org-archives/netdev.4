Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394844;
	b=LNHgmCGAFk7VmWtU1bhufNPQMHTasHPvlqcUTmlp6LlGc5YJApfaEagK+FOvmsYMOhi7
	 ZZs5n9fMPotbqNO8g05rVZYIInyB6/wmnEakz+CUL7iF5wRRKavaTpc8AxtOPZQpo+u2y
	 G7liVoxge4JdnfNQRX3bAsBDnY2c7YkNaIWy06eCKUBkwc005FjyUIUUdNd+csJbz3TUl
	 ZP6Rqq7TfHiJ5dp5jgIuAS9pVOvEZkpoVBVs2xXYs0C793uBuTDAwfhayaW3Eo3Hzc/r5
	 gf5yxbDywC434+Ge44AZyxXzBQrNrs7Zfp+q32tgE+TaUPe9moPOL7WIhjolsJZIKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ogxrE4FZr3O7NFPXm70bPamV82uO+pjpS9E1COPWsg=;
	b=XhR7uR2yCEHK8AjzSKcPs3O297NszaOV0cF1wTaiMbSzlsVZBvc0WzklYLb2tnX7ZWit
	 rvIjwVdTLM0Hhl/fUpiUlMF8fcduSYfEhV+s+IwzmdfziTAiGezPR93GfJ3IfdCOxkWfH
	 /HH34IpLSOTJHi80sAfKqlYFRcnVjeb49rXUwWL39/qsZyz/lXo1Mw+zHvQmqaUIyqcsi
	 tX1NjWFtmKtAitGul7ys9UQrtrdnJfVaOXpNVcMBVfzyQwdotoH9MjCfrJwm2HpQ7G/Fx
	 BryJGGaHwVCbIXAxCPtsxKGKySZmJX0YiBAtMgg/zokbWJ8sBAzdw2esYXVR+u+MGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQmcSQOz;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC51606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDC51606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQmcSQOz
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49355a50d11so41798f8f.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394842; x=1796999642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ogxrE4FZr3O7NFPXm70bPamV82uO+pjpS9E1COPWsg=;
        b=KQmcSQOzcU0ljLTH2rFJnEuxM6+4KptgDNCLUQ+NbISR+PSXEOfM0JgAmJOaS8eTk1
         1yzZZnoxdiK04643MlJtGCVX62Ha6dS1e9HLX1qWalgMGkHtCGuvJ5ZQ7OTcYHdh9ZCv
         UtTDS45ec9lkwuNk4ha85InkJMPXhoXQK3NUJJmziCU2JqjXSqfSPgHb+jsBX/ffjHHK
         fzPHeKzyKxUx4+VnUzHzEZr9p7luXxPFVl22bEcX1P0jPhvJUWtzmLQDtZkbKmeBAeSF
         hlhZjQpNw6R8xhDakkKIHPuwm0R87sQEBIS/6ufillPcRbG5WzhK4Kzoew3d/4njJHTa
         OXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394842; x=1796999642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ogxrE4FZr3O7NFPXm70bPamV82uO+pjpS9E1COPWsg=;
        b=HqTiJfv2mDmC/t3D3j3qkKNw4fjXwYEXYb/+XKl+zW0l3Kmutna/qefS8wLHvgVmj9
         W2PFK8ZaG9abBp7RjsBZMeRZnmplErt+hWtNqG7alQNZqFYre5R+fXRSHgsKAjoJBJSq
         cuUOU5Cx2HCdVp3BxO2e5/EHZN1avx7RbPJvnENhj4f4xG+nepYg0i3p+vCtfAaUBhXC
         1mxNgkhRkwSg3hZyd8d7GfBQHK3+cFm1LwcMby/aGIXuioX7/UvoHLR6orwf9kbJe8px
         c1pqMz+/HnDrt78HzUEhoI+NiWFjIvFcnG1tv2tp/0Udrenj5oJ0+o1wgU3m845Ho8kH
         tkJg==
X-Forwarded-Encrypted: i=1; AL+hErFR8NyzwfPljgchAWpP7iJbo/5UE+AMzrZUFxJ/uAMLlPJUh22FiRgXWjBwCXdWXhAK1DY0jFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/XCtl7nxPh4ygNPyMHt44Pasa1C6t5jYDhLSGcuWpRFG78rrw
	Yf0/J0YybxVXKaOBgBJyaqG6rwgyxhXY0Js3hOSf52/nKK+HrRp2imBd
X-Gm-Gg: AZFdTZfk/2QOtniufoZyIUNx37/07OaycAo33Kz0gWIktO8YpRJtAiMOvVs5Dw07S83
	EjYW2JFduQxSf60Lni+Yn+Z3+OX3ZaHXRFOcWKtCkk1mdYU5ALr/pwjT5v/gYwWMSzS3+djmIO5
	N8qpBkogjcKqZ6VBX1q11OMXRapOCaSvJFcpofJVxfolPQS0/oH+p43p8GSF+gJaEQF+q82S0mK
	BevloSe25e+40+buxIxezEpEuOhc/kjjlpdhtxiCvxbI4c4Cka4xP3fWzgPYF77E6nxrTgnOC7m
	5dnX3fNCydbxfSppQtAmscQIoR46tzKLnDeQHaFyGylVqX8iyL5mwRNHd6s/ontZVJ/5UC8SM5s
	JLX/TGVSR/Wjc09TirhG0DRBT8Y3/Bha+nbu0rBjlhzxl+vHmBq0+bBCTKw2GW4JIl0KknFmTsF
	dfn5QbQNaUpIVeNuISyF+JsR4eGSxu35TLWEU1NW3/lZ4lR5G08tOOlKUtkClM5M5p7/q6JBKaB
	ax2oKM7tQl6oKcKp3ievpR2/pyGBQ7+neLSApWZBOHQAvWdyTb32bb64pJPh3WACyW3NUDw4Tuc
	ArF9zdL52K+58892VWTpJ42ZV96iN6TtqJc1I/Ld3pobq8zXsPYFLl1aHIKl6L98ukxIUUwPx0L
	ff/tu5vUCgkOWCtnzOFI=
X-Received: by 2002:a05:6000:603:b0:48e:6651:d82b with SMTP id ffacd0b85a97d-4d1e32b2d1cmr4799174f8f.2.1796394842211;
        Fri, 04 Dec 2026 06:34:02 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d17302b0d4sm5945142f8f.29.2026.12.04.06.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:34:01 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Sunil Goutham <sgoutham@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org (open list:MARVELL OCTEONTX2 RVU ADMIN FUNCTION DRIVER)
Subject: [PATCH net] octeontx2-af: Prevent double free in nix_setup_txvlan()
Date: Fri,  4 Dec 2026 15:33:15 +0100
Message-ID: <20261204143316.649751-2-fourier.thomas@gmail.com>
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

When the entry2pfvf_map allocation fails, nix_setup_txvlan() frees
vlan->rsrc.bmap and returns -ENOMEM without clearing the pointer. The
error goes up through rvu_nix_block_init() and rvu_nix_init() to
rvu_setup_hw_resources(), which jumps to nix_err and calls
rvu_nix_freemem(). rvu_nix_block_freemem() then calls
kfree(vlan->rsrc.bmap) a second time.

Set vlan->rsrc.bmap to NULL after freeing it on the error path.

Fixes: 709a4f0c254c ("octeontx2-af: Alloc bitmaps for NIX Tx scheduler queues")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 199723d5ec94..6a5643d5fc3a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -3804,6 +3804,7 @@ static int nix_setup_txvlan(struct rvu *rvu, struct nix_hw *nix_hw)
 
 free_mem:
 	kfree(vlan->rsrc.bmap);
+	vlan->rsrc.bmap = NULL;
 	return -ENOMEM;
 }
 
-- 
2.53.0

