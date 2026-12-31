Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798740875;
	b=xJ+otAt0GNfV3+k2I2A5CpEyZTseR7Me9Cpes0+qZ6A1fCCinuC4PIcGKI3DjtwN8Vjw
	 XGWOHE8rqLwZeKuK07EN3CC+xXCfgmoB53iDhZFeIcd80bhd4IDEzbz0DuUaWmIgIXBw/
	 y/lpHPOzFc5Ts02JMohqtyWpai0kQOYM8z7IZT7svIRcqTSdXsh5TVyIkBMY126ikKc+Q
	 gP+3HQZNf/VHY3WZve0BtqKHe1iRhXgU0aithMN2JsK6e1XPJlYuJ/BdT+wS50Qb2fuyt
	 HLQw8Fetu5O6KqsaOZ6LSiMUhydWag1tZj/r++7DuLebIbhxtvWG1bKdBx+lmWfZ9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798740875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2oBBIDcHwFe8+6dIcfxj+ZhK4DNDnuFv8ZMYQF75HwE=;
	b=ocKI5QtHML01eB5F6gA2umxIG0OhRD/K6w2Bs2UcixZ0axF7XyC5LB2AuaY2aW82I+GY
	 dYZhSUYJOjiU2arJP71GRZchlCJ0f+4f0T/e3YY36rjAPbGHMwPpeqDEmE1aRblmXbOK5
	 +ap5Kv3twJonESEMDoY0+Cr8zFc33+94Tk3GUAAhQEWl/5xRt4xN/Z2STvnM2xhSIHHYd
	 jhgR/P62HvjWmFqOr6vZQvK5ngtLM1vUxRTA6NQrLekmPz97He/s9s1Bd0y4bujeGBZTE
	 GoZC/jGtUcfY79TXe2UxfDnrMrmrWk4xsQWM8nVSXFMuQoNEo2WOEtLuKm0dKIUhT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAnGql82;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB65606A684
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB65606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAnGql82
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-721201be263so4230319eaf.3
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798740873; x=1799345673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2oBBIDcHwFe8+6dIcfxj+ZhK4DNDnuFv8ZMYQF75HwE=;
        b=PAnGql82m6Iu7Mn2Piv+/RBF91fQx1LbG3/2VqoxBZ3evJYb9QDcEFQ1i0QUlh6oT5
         ARzjAYiPLGL8wXgy+gQH9aORWEXlHAFwojibvNCw49tQ9au/Kx7K47h2NWxdFetG71Kb
         Olzms1bie6BjxFJzU1wgpYRDI08jReBafNpGHLDgHsFDwT9rNr0sitidsLnEmN8UikA4
         9rlw60aiAVxRJPd87VDmNQUgAA+FPls6stcCw00X+4LxOOmRIFfqy18Edn81bTUb/WlG
         eyB0JGCaLGf/9yeOmh56p1nQs3K402x5ODwEWClzVM3iTV9vEM3m2Y/RoXb6Upn4qzHI
         k8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798740873; x=1799345673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2oBBIDcHwFe8+6dIcfxj+ZhK4DNDnuFv8ZMYQF75HwE=;
        b=qDVB0fa4ranqiycByBr01Gth4hZZ0wOkn9o3dzhxs0rrccBKiEOWT09H+lOdZ0UPNd
         eMmprarq4j8UXgtMND4xSPvg1Bz8r4KwGia3+fAgJR9+6IADy/mm6HA9U+Et+CDR8o8Q
         6uVJmfJ3GdTdP/IEJpjcgjHPPEo+eT4frnAkBaoifOM0dC4OgIB92leTzLQoApFHdv/L
         Gxf2pO0I2yuWnHVFKqeRvuC1ys4+9PfEmIVY5kEuuu+iqDmCw5v4hU6LWJi55/VJ3z8B
         qV6OaKi1f7pY8QfkXdwOxHTFW8NEw7TD+zi8OsCMYovFuQ2vrj0MBLi7B0eKmVGL9Nn/
         Q0RQ==
X-Gm-Message-State: AB4q+uEwDE862zg/VK87sUIXYImIGje+prMDdIxrx7wv5E1pgt2h46Xs
	thdgKaA8LYVuljZtu6KywJqy8vpqlztQDe8dH9I40w8/Kq2LVsIHwOF0lQ1awFY=
X-Gm-Gg: AZFdTZd8cXnOKlR/Wk3+R8iq4yEN65rXM+ALi2pDrPjKs2IhPKhgSdN8fTP0tz5pXXO
	Tu+JxPuK6CsBC4sx7rU5Jaj1ISx64A92vXg7wZkU2a0h4krSlx1Td4npD2Ajswob4Gs9cxpAQzt
	brsczMFOTPF70uUVKj4EqbBJD2s/rFfeTxKFabtioUVUwCVqwOLOkhk35Cy7gIm8HTmQ+M/RfLl
	5eLyfl4GaA9XUwvHCzY2BUlSr0MjUn/qTnRheagS1k5S/HlQyClwHq5pHXMKOefrRDrBbnnAjYx
	IVd9q4R6Q6FdwSyMHIdf74hmQimbooT7My0dGKKJoUIaiDBa4tYyAYuz3gFJ5gpWmj3ZbGWGd1H
	yOe/nMfE3LVELIsAvg1/rHHkdwGsxyL2XfHfjNuXDbdu9hDPvvKtSz4scHB3Svwazh5gDuHTIZi
	3+tdViaHVp3PszZG0VSm1SAF4cb7G4JFeUWY0gkYjjFE4IO+bZBpvCKxORP5Ev5yXvvdwwWN3ZH
	w5bjKSqYExRvjmC+pcapk5plFuIN/cY31n8MBQk3q5FA2IqqVMNGRSKzAIPWm9prQxKFDIKp1mH
	Cs2KFzjNYf+drpkJn4nyb00lK64TtkBPMclD3fD0ytq4wlBKLRW40Gp74qz2s06uxYXdXmEyWkb
	QEBUS+NA0Y4yqlSiLeNHZyWtd8v/SstmSZfcQQPy0huWLq0zlhoIY19x/qA==
X-Received: by 2002:a05:6820:4d0b:b0:72f:5928:e306 with SMTP id 006d021491bc7-73ac3c219c6mr21268496eaf.21.1798740873511;
        Thu, 31 Dec 2026 10:14:33 -0800 (PST)
Received: from BreadToaster (c-174-170-28-234.hsd1.tx.comcast.net. [174.170.28.234])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866569193f6sm35172120a34.8.2026.12.31.10.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:14:33 -0800 (PST)
From: Owen Schillaci <owenschillaci0324@gmail.com>
To: netdev@vger.kernel.org
Cc: stephen@networkplumber.org,
	idosch@nvidia.com,
	razor@blackwall.org,
	Owen Schillaci <owenschillaci0324@gmail.com>
Subject: [PATCH iproute2] man: bridge: fix incorrect monitor argument in synopsis
Date: Thu, 31 Dec 2026 12:14:03 -0600
Message-ID: <20261231181403.251155-1-owenschillaci0324@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The bridge monitor synopsis has neigh as a supported argument,
but the command parser accepts fdb instead.
The detailed description correctly documents fdb.

Replace neigh with fdb in the synopsis to make it match the implementation.

Signed-off-by: Owen Schillaci <owenschillaci0324@gmail.com>
---
 man/man8/bridge.8 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/man/man8/bridge.8 b/man/man8/bridge.8
index d2323521..c7ce07c8 100644
--- a/man/man8/bridge.8
+++ b/man/man8/bridge.8
@@ -309,7 +309,7 @@ bridge \- show / manipulate bridge addresses and devices
 .IR DEV " ]"
 
 .ti -8
-.BR "bridge monitor" " [ " all " | " neigh " | " link " | " mdb " | " vlan " ]"
+.BR "bridge monitor" " [ " all " | " fdb " | " link " | " mdb " | " vlan " ]"
 
 .SH OPTIONS
 
-- 
2.56.1

