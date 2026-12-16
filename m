Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458738;
	b=fZIwZ/MhjxXpDAA0Ihx146yLYGfiG/PD2i/x2USYf17odNHJFkPJrK/Abv49EiCbEN86
	 f4GEiQYfz8Tv6v4w4/uJZfhO9GCZ8x//6rR8HsXnRChKz4bACHvdFl4hSX9qHHqfCiabj
	 01juZJp16FfCxXlREP7X+cow96XHDpOFhe0chXEs0rhhI0vNOpibARu0Ehw6/E8m5lZRF
	 H5wbdVpzl2DMY+0TwfPCUTgt8VQrmdP8nLCKcUDdpBtB5Aw0kvWWhRvw6tgf7oHiDFdoU
	 fzCYMFe3GJqOeL9p4+o0Abo0rPK4pLqGIISZ+AQCOFfGhbLraJAHNLwPv2UQ90V32sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
	b=T0YQCAy6EEiuN39W1izlyjfNvRTU/rQi94JPvH9FZ4jILEBLJvh8dYvT1kQm0hzp7gIs
	 b5qYeOYM4TA7zib+ItuQFXzGCW2E1PDVMbIw9mjWFbj7/lEsgC0Z5k/778DR9Tc3fQLhT
	 WGJ3Pt3QC2Rgk06ODbE3wvrkQJyJ3v3ERbMS3TvpAOyrYNZUtL0SqYz2Ce70PIBsVvaZQ
	 QqWVo7U40uqfhohSpWYi+aGcGcBMJzuo71yer5ZUygs15rgjYc3HuoglhLP+tAAQ8KVQg
	 +w16xtlgSF303beF7OirxptecyC7ocIrWq2oH3wf6tfDb1wjL4XV8m7j7DGhPz8mt2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQOI9VPP;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD61606A32A
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 22:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD61606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fQOI9VPP
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so80996a12.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 14:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458736; x=1798063536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
        b=fQOI9VPPqCdwyVqGA51CMxEhcX/5Xv/nke9uNDJ4bJAfnh4HAT8go593fW+IfzXBUt
         tGZsgvMdVS78sof52F8gbymvPfjVpuhK6AVwqSDmFn5KvGANV9RMa8pOuY4SbDYCMmFS
         kaNQ0k8jX5jSTXN+b8QZ3YPzoldOKKMmSsiweL6q/8xlMm5ZGGDss+N6+q9Med5ugkbo
         DnpP2JFG9+aVUeUJNxftUQ5eVz0dr0bi94F97b7j3r39glBuwpf2aOrI0ZduoQ/SxPdC
         NG6y3Gf4fnJ3r5cHjZkwBKwioRfnwVzGk0r5qXLIvyi8gb7XWVQqDOCtmIFB4gWN49Gp
         Temg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458736; x=1798063536;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kPzcN3uPy67davDm9woWxP6Lp5N9OC29fY2FDzdDJow=;
        b=QKnxhVgusVheGhpOESsuXeM3BsJ6kS4PhUFqCImSf0wovW3rYdsaw+rpEsjsp+LpIn
         9XGj+YUC36tct/yMi7JULfdNlfyZGsQwDeyxMdIOqfB2xZAayBVHWDAmIDyRLvbvnj8M
         Hhf9EFo2uwX1HkOFtOI/h+khWstzz5GgNUANCBXvzBkSxOWPMCD7XX5ALs+tztB0fEJz
         cOwX7u+J7Yrzf/3RLjPmolXfC3pIrdOqZryGl9lIe18dY443AclXTf0oq9CVnKGs9oC5
         3KJdpHHO90tmZWQZ9Trbd7MQ7SNpMoBGowKnc3DOxC8v8IWilBcRNjTidbmZTNhLUgiE
         98Cg==
X-Gm-Message-State: AB4q+uFg5BT7iioFB+m3u/ySRZ8bQeE7WDl8a73huU8QUhTRjPaiNGgm
	AdGuJJti/eiTFR3lhQzngno006GCGDzIaFgIIOHk2zMz+V34Dh2cezOINB8GEm+W
X-Gm-Gg: AZFdTZf91Xg5aO2tsZIXK9b/C6SFa9F9GIwoMW7475qpZI4n6Zk1My8LQtwL6wuEgd7
	IdWJ1zPpGJ+wdYkzcDnR4Qex1v3Xx8HnXEUdQPc9TJLKrfYUxGfHGGTHmo5Vr6nIDrnOv6309Kp
	U8mcBF9Vl/sLwAY/cSXywsL89ZNT8VUxYFRjAj/KHMxs8XIah4hM6G/pTfKNYREMpHLuz59z+eG
	N0jHWduGTXc9FR+6mTU8L6/y4nL95+aP+FaK/nUwoQYcLskS2cv9Qd77QJUj1G+70sxbeSZi/hO
	MhQRhfmlMpCSz9Cok/ozu3mRnfJWHIxPQLSjwuVUohomS1u+uKen0clzy9ObNeXzG5piUnFDLzf
	7CQ5huALM/9EzhnU3XdfzcHEj0gv2Cer0N4C1sqrNEuaBGfDSAQ0spPDM44SsHXCndiUevEWm9I
	VTeB3GhSEJ3lUM9PvpXkzhr2dqE6qFTxWuFMN5d0onDci47U+uEUcjArdUZYLyV3F9hEIRUiSvF
	b70p5t7tQ+ygWhq5x1k9CzilZnPLYEASa9uZKChKMce1/dkRWVTEIQETaNDTsIGsBN2T9jjMubJ
	sVgSpEuFC4vrnYEKowpMM9xkps2FydoPHEfORLw1V5FpStQs
X-Received: by 2002:a05:6402:4416:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c932e3ab30mr2996060a12.10.1797458736197;
        Wed, 16 Dec 2026 14:05:36 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm2328427a12.28.2026.12.16.14.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org
Cc: sashiko-reviews@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Subject: Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Wed, 16 Dec 2026 23:05:35 +0100
Message-ID: <20261216220535.320228-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179720079183.3136.17404365504694514561@kernel.org>
References: <20261209213540.409737-1-wafgo01@gmail.com> <20261209213540.409737-5-wafgo01@gmail.com> <179720079183.3136.17404365504694514561@kernel.org>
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

Thanks, v3 changes:

- [Medium] setup skipped without error: the result of
  b53_serdes_init() is checked now, with a warning (e.g. when
  B53_SERDES is off). I tried "imply B53_SERDES", but it gives a
  recursive Kconfig dependency with "depends on B53_SERDES ||
  !B53_SERDES", so the Kconfig help names the BCM53134 instead.
- [Medium] no link change reporting: pcs.poll is set when the host
  has no irq_enable, and on 53134 pcs_get_state reads the link from
  the SGMII status register (page 0xe6). I tested this with a local
  in-band DT: link and link down/up are seen.
- [Medium] neg_mode ignored: pcs_inband_caps returns
  LINK_INBAND_DISABLE for 53134, the SerDes is forced to 2.5G.
- [Medium] unchecked reads: fixed, every
  read in the 53134 setup is checked. A failing b53_mdio_read16()
  that stores an errno in the u16 is an old problem of all
  b53_mdio_read*() helpers; I will send a separate fix for net.
- [Low] disruptive pcs_config: the sequence is skipped when the PLL
  is locked and 2.5G is already forced.
- [Low] serdes_link_set: removed from the MDIO host. In the in-band
  test it powered the SerDes down on link down and the link never
  came back. Only fixed-link carries traffic on this port, b53 forces
  the IMP port up only there, like the vendor driver; the commit
  message says so now.

pw-bot: cr
