Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644591;
	b=byJFWK/REYd9DdWEJFPUFoUBAlCHNLD7OmfZq9bEMpM3b1w1InIWsgLNPYb5wUsjRn/O
	 DMxxutOBFlKv3Zec+yyDhKoYy5i9BgwRkcDPPdX9BqcvD1+ESP+UFh09J9DLZ8QJYtLlv
	 HxhMRwooxRZ6A/sdgV1OerCteN+r2VeMELy3066epJ1wxl6j5Dto+BwReWOxomMppN15o
	 tf6ltu41bVymf/y+Ufd1nRLvc61P9daj3X40GyGzPjiK5NbniHRSuvp+vCGzMynTxKkjn
	 8sJYsUM1AkM3estLQvDNgEIHhd4o+eILmAr5N1haPoQSR/vsexFndUn+lwdPGan9P5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
	b=qQdzdLCkoHrwFK+P+jiHU0VEFidrI6BtKsnKiKHSPNv+eBxXbP2hO+r3sfy8ReHvMBjT
	 u8CoZ28r3UkFVczi4oUc+g0f2JkIUpFpQdVieNBg5Bl2IJtEaOLrrY4lPJtHcYovkjjVz
	 9tdYb8WzaWzGLzZ8tzcPpsnUJdWK57UIkbolv4mjInNeJ6EKDD8u58vJV/jcLzhWo/9kM
	 8K+rGNPhMAAtgAO6SvHvESW5QfPxA9ZXTSbiTxrBb6sSq/MVX5AoBYLsLsBawZQqb/ToD
	 338vQl5gAuHJn1G2dl8dWtx/K6XlamChC35eBNsAOc6FDVODRR6uBSY0Es9M8nTcXBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vd5oCFqy;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2535606A32E
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2535606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vd5oCFqy
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2dca7d39so4228447eec.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 17:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797644590; x=1798249390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
        b=vd5oCFqykFmSg0Y5y43yJbZLVxMviKMv1bUxcDeRSPKXSfUndyZWgRNkAwW43Fkt8C
         OI2flJ8sWMvq5TtIQF0vlQBsniR9cY1pwngPdF0mOdmFHKh/3ONVthgAE2tjh0Aj8N9F
         uovn+AKwUlOoaxio6uUXAEyMoRI1XeaMvrvaPBVug64aatn88rJN4Pm/xwUnh2pyAQJQ
         Yy7b2G8BIL7QmG3HUnNNdf0XVQuqA8RgtBBVCyW3J4wvpOoWkq9SLyptMvab8Bj2hTrh
         /Z/kLI77B4MJNzVGw1W2uXz/BkZLyiL4Mqu1AojI40jObVSLXHOmYcYC4QgdQ30HNSY/
         quqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644590; x=1798249390;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nILRJQuKOLWggQN8C8Et4WHmmHRroZ/srpFLMxjbTEo=;
        b=CkJE8wKX3+1TL7Ym9qlpEItyxRjTxBgBWtb/zrwm3VIVJrsjVi8HZQdxv9am4muwVA
         +Ts6NJ9tKhnr7a6I2ofebbLNkA4TGES2JvzvhnB2yc0DEi95RI+oH08LOLmm3ndK4esR
         ncDaCotxB0Dl4RlOdjoFYA/uBXfbJHmMJGlMJwi9+f905/kQ2LNA+y9xHH/ARqCnYBz3
         eKEvsHk+9WSpPbQwHvEMS1ErHxOWDHIPES10hDT9UwDFDZ30Zno98TxND4mVZ49rnYSm
         9hjwJ14fze8dH0KDrkLKFxKtl/KHBUwRSAdNJlwtZczO32AXGknuhhC6EkNduMwqZNJk
         mrWw==
X-Gm-Message-State: AB4q+uFEo1uQSzW9qF80IW+koj9RxsO8GXpThZOLimCsv8TNgkfXalqa
	vQHQztRIssHkDnUr2eAhXRReVp2FHjfgEoy1m6uMKujlkQvhNJWSRzGc
X-Gm-Gg: AZFdTZff32UujqfTfZ1RwgWhOtMehIuMQsqF3XtEEVlrjdl40beofpB8TIKyEK9gFhJ
	uyPkaoukIzcvTEAkpMqIn27uwFLfFTxq5VzT/HvZPB/we8y7M4jOlPLUIkdIbkGAjz8+y1Y0ZNO
	/5yRDDc288LgxeVk28kFrDIl/0fWsKwwShw3yRxLoPReg+aHyXul3FQm697EyDfZF2CyAoia9Zr
	1QgrJ0RGreWg0/xGFHn38Gg1jqp1iLm0JL7mE9O+liOJRGOuhuDNVNsZtl6sgQ3WK2FkiFLAA87
	89intVFYw7o8+FHX+byCfhPuFKtHq/uL9l7uYhsPvetrwj9J9N8sdJhMTObvRacV6h+O01dz6MB
	Aonlk/m4qS9pBaUvrPbBR9v+ivImBeqYffc3KT+SFJRU0at7/+ATPuBQYGJM5RTeuzCJ/+p2bfQ
	//ghj94PS6tcN1M36wykMXmT2hiBLUK3Eudfd42Yjilr99Wa8d2fY4V21712VOXdAmRSRsPgabz
	gqEsv5ukwhNFZJzi95Osxd23iFyymZIp8PpDEWorPK74Zc4eP+ZZZxLoKXhG442t4f7VW1N/7QZ
	u5LpANrWvgi0YTQW0pzehp3M5PvQO95EljWicYKZF+i8F3rdledEIes0MOLlXOQBxihZBQPURas
	oX6YHUkK3B4Uolons80Wm
X-Received: by 2002:a05:7300:8193:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a9ce9fb35mr112115eec.1.1797644589764;
        Fri, 18 Dec 2026 17:43:09 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm982022eec.26.2026.12.18.17.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:43:09 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: dima.ruinskiy@intel.com,
	intel-wired-lan@lists.osuosl.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Subject: Re: [PATCH iwl-net 1/2] igc: restore hw_addr on resume after a failed register read
Date: Sat, 19 Dec 2026 09:43:05 +0800
Message-ID: <20261219014305.3734297-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
References: <20261205113710.1833153-2-fxgsell@gmail.com> <a2afa14e-30a3-4e4d-8274-de678cadf830@intel.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 17/12/2026 Dima Ruinskiy wrote:
> Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>

Hi Dima,

Thanks for the review. v1 has been superseded by v2:
https://lore.kernel.org/r/20261211012057.3209941-1-fxgsell@gmail.com

v2 moves the restore after pci_enable_device_mem() and pci_set_master(),
at the same point igc_io_slot_reset() does it, and uses WRITE_ONCE().
If your Reviewed-by still holds for v2 1/2, could you reply there so
patchwork picks it up?

Thanks,
François-Xavier
