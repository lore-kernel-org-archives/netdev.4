Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721054;
	b=sPuH3RLTmlbRDnyGONO3IMGcyOhOpZX+aXBEpVsBoUyrCUtaPpiIDF/nTdZQcvFhuur1
	 NeKxTIQ/8sQgORnfqQtmd3CgSx64GBUrmLEVxyUwC7AUff/Z5WfoD88CYljrioF8BeXH0
	 hwnLhtZ8nudp1Zz8wOiuUghjSW4Gv2O48/0lCRv/dPR0qAyR6gNyS/T/nZnkHgWv7g4Ko
	 uuo8tl9L5ag0heBTlNeqEFR1jDWkMlJXGsb5opwDC0pTd+TgczyDp0P9Ggts6uV/PFkCf
	 udK6iVY3AjAOuO4OxnX+DS5T+s0OKMAwo3VRARxtGHqzjtpk3SYk7dIbFciCApLwsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
	b=1FCqm++HpccgGp2WFTjxnD/GEsTNkeZWXPNcPEmSTvqSlFQ8EWpKHfza159GQzB/DNaB
	 FCf9gaH8IuYJXKJmejePQZzQC7ql96uifgzFr6GXZoR0xrv+1Zl4XOOkbmEOIFm2rnGCo
	 beyeKSD8kdxlMMIyrkmMoY/D4SPlv9pbjvAkHEurcm7EpMZdze/ZvXv0+4BFvLGmlqJEa
	 Ad1PWWiIp548mT3kj83946bCM7zflF6JCzArX9VTzor1Ty7I0sA/GGumHCZHw0QSwhSbi
	 pkIZ8HaTp6+oppUm3MrGAk/68XmgggpswZcNu00dqT5xzGCXpFmxpWiKcvtcCJBjKsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/KES2+O";
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5206B606A333
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 22:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5206B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/KES2+O
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f03f54a003so2156358e0c.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721053; x=1798325853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
        b=N/KES2+Oz5+ICVicjX31kj81L7gl4H8lvmu1S2GqMWmjItdCbjey42/EI4t1uokaAv
         0Ke7BlucSwoIDXLG8SG0qQynR0g9JSWATDBAmlxOyOF23L/nTGXd9r9Yg486aZXHYsyw
         lP0+Yt1cbAsMPgMc+54g29rl7UTSEFnlOj3m95gSREiTN1ArM5lTwvsEsuEwaVqCHeEo
         6NN38jUOWEOFsw/XRp/QmGtGDA5MjCiFLY5sBoCzE6ITRfwWgGMZRmavkCtOZ8CuTArs
         yJGc6YP5itZ5rqKoAeGuypRmQOFFMrP3AubJXSUi/dkssijIDfNpc2hP9YlEb8dB6gLq
         +l4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721053; x=1798325853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfCxw0Puzz4Xo9veg3Q2nCq5Z+5HHKaShev0yxBW+o0=;
        b=CXfCiRgkvQLlU3X9WFoiif6eCdg1YsSaA+T5mg3hZElnPoiGEeNCLddztyGonLB1NR
         3iWTpl9CQrisr82/NokdMZIdyxpgTeq1nROMrtc+wpRf8Kp12cn7INFr5lR4/YZp/3BV
         e9iS1ro5dQP/1uxbn/UF3C6Fv2Yr5JWzodXy+FOuU+D+Ly3c11zYh8A13W1jLknyv+eV
         e0uOhQRniNtsCfTqzfz0UHtAWeEeOvyLKUUqUWj1grOijGdBvcap5WToIwYHTPZ2PpfD
         /brnxCjSFyhz6uqWF+ae1pwzpvcHeEPxRJYCuVqjFQgDnty9wsYORjFwOjILi+tXRMFO
         GvNg==
X-Gm-Message-State: AB4q+uHgm/vTnH3EBzDq41UabrrjvfuagHT8lXIThnfbi7uASVTXeYtk
	YZfYRwr8QMzT/BeMDGy9XMCBNKmQcacsFnySgw73sOViDCO+NCy+d/yd
X-Gm-Gg: AZFdTZfE8hWIA9tk3GjG4MzRmZ1ahaPXjmar/NevG6HYRDl9Wz2ckwBoKrqIujTtKap
	CTLg8w0pguyfCiaC4WDd/8m56c0JZATEPDbacyGop1X7Ps0URnB3fBaBwDWUl/lLQYoigE2uSnX
	820Y49P5BAkCLx7/9OxfbGEX4E0AGg7GMF2hzDmhcqX1kC2ahle85kUM0v2I3Qi1+Ab7elMwUYA
	z/5us0omTTpu05+VVWZABz559E0qqZUretLFAUNf60SY80+3Xc6THHaGorJo0Ik4HpcLopcjJCy
	LezysFBMRrvQCjfpRZf5k7RH7kfybQgbyPxeBFeY9d0EqbLuy1+9NdXWStMpDE4CVlHar5oM4Tw
	n/sfxKyTDQZGyQdCbIMW2BeHLEclzRisurf0athjh7msdAw8JnIyiw9kipl297SuuyvumKXOLxr
	xSv4itw1p27mLBCPqKNiyTRQPk/X58Xgk7+MscakIRlHIKBFnrgfGp6SwfgmJ4rDlxQOuW4c+4Y
	t/7UlgMAK4MQsw0rYR/T2BNDrH4E5bbeImzFTFrdMcEK3m+tnvxEFI1Y8wRTt/mEi8++M7vYRtb
	Zpr8kBmEh16ACtYOIjal3hU8zApxArjouy+As9pSTq1MwAT4JGEtSQVqY2NmFgLy46L0t5Xtuvp
	1M0bqlql+gexz/MknYgDpMuEItwgWxvZohEwUg1gTJ+WwgZkeysQaXu8UaHM/vhwmSa2w7WhLWx
	0tEg==
X-Received: by 2002:a05:6123:49:b0:5f0:ff6:683 with SMTP id 71dfb90a1353d-5f1d89ef3e8mr908901e0c.20.1797721053167;
        Sat, 19 Dec 2026 14:57:33 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8e6543esm777351e0c.0.2026.12.19.14.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:57:32 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] net: dpaa2-switch: fix error-path port cleanup and NAPI deletion in dpaa2_switch_probe()
Date: Sat, 19 Dec 2026 22:57:29 +0000
Message-ID: <20261219225729.31587-1-davemadmaxxx@gmail.com>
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

In dpaa2_switch_probe(), the loop variable 'i' is reused across the port
probe loop, the NAPI setup loop, and the netdev registration loop, which
breaks error-path cleanup in two ways:

1. If dpaa2_switch_setup_irqs() fails and jumps to err_stop, 'i' holds
   DPAA2_SWITCH_RX_NUM_FQS rather than ethsw->sw_attr.num_ifs. Falling
   through to err_free_netdev either leaks ports (when num_ifs >
   DPAA2_SWITCH_RX_NUM_FQS) or accesses ethsw->ports[] out of bounds
   (when num_ifs < DPAA2_SWITCH_RX_NUM_FQS).
2. If register_netdev() fails and jumps to err_unregister_ports, the
   unregister loop decrements 'i' down to -1, so the fall-through loop at
   err_free_netdev never executes and leaks all probed ports.

In addition, err_stop does not delete the NAPI instances added with
netif_napi_add() before removing the ports, unlike dpaa2_switch_remove().

Delete the NAPI instances in err_stop and reset 'i' to
ethsw->sw_attr.num_ifs before falling through to err_free_netdev.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 3 +++
 1 file changed, 3 insertions(+), 0 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -4188,6 +4188,9 @@
 	dpaa2_switch_teardown_irqs(sw_dev);
 err_stop:
 	dpsw_disable(ethsw->mc_io, 0, ethsw->dpsw_handle);
+	for (i = 0; i < DPAA2_SWITCH_RX_NUM_FQS; i++)
+		netif_napi_del(&ethsw->fq[i].napi);
+	i = ethsw->sw_attr.num_ifs;
 err_free_netdev:
 	for (i--; i >= 0; i--)
 		dpaa2_switch_remove_port(ethsw, i);
-- 
2.43.0
