Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698708;
	b=R42gAvjwtw/bwWJ15OYZ46zy+nO5gxyjLX3hLLRIIE1yJjeI2StKFsPFnDewgFaru1r2
	 ojOu68HGlAL8xOZoipNTJFVTSGGrE6bNBzOUUQNpqjTPnCBI3I6pVL26WyaPNCey8djx1
	 bkIZyROyTJu49t7cKOP8Qd6E0MJKVFYaRD+Mlgvv9nFh2Y4Jb5Br2WC2HDRefwGpkMzPo
	 XpE7IzhZtegmGuHW6Qdd0zCwY0fP/es+LwoasX+C7kOnznFCEh96xwRogX9xdWqiSaVMs
	 LukcSPGNR0keqIuU6i7gxtI35IW35XfSCNDkYgmT7RG/TBqXjm2S9n9XWUn2246Z1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+KszutHpsoEXYF32P8s5aQNAmGxCOzg73L9gFuK8OPg=;
	b=iR+/exFECggGpFMtCYAdZYv564BInz3kMMNiTKNW/Jd7ct/nKVqATxJBh24Z57Wxu7tz
	 nYyAdGqtR1AxwHegfMTSsAVofEiPPGTcC+mrlygsOPmA823QhRZR2Od3Agz+kZM/PUozS
	 GZoITR++HxbWw8v3mgFG/L81CDyRxNmxfEbCH708abhR/eyjd7qJ7VhON4o9OkyL0qpf2
	 WnW13UXHqVDtnc1KtWVnHucVIi4U4IIGe94zMHDL9r1eF13DB+Q+uSV7gqsHFqDNidqHW
	 hyA00aCtISAq+Ub+O3DwV8SlhKeTAspX1xa3n4FeZfz8OZNqgAuLLoEoW6YGUu6EU+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkhtXDOi;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1CB606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 02:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A1CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkhtXDOi
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b271e573adso1830953b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 18:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698708; x=1797303508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KszutHpsoEXYF32P8s5aQNAmGxCOzg73L9gFuK8OPg=;
        b=EkhtXDOi/4gOjI7DGxSuJ8+C+cZ2oJWdpyBJA/rNKPjYFfXspkxT/FigTdcGWdi3Ve
         teASwaHcMJqlz+XtpjaOJAsJh/FK36APBCJ8iBJ2yPcrGmixTJm0P/b1XWxSIRNQ2MfS
         6IiiJgwvbZcRGtFUXFe0+X/vTZS0ytDDHx6HbfoLohW9DgXRc6PpXiZx1n/y6FBOyYSi
         BtNo8qIFRv87M46QtnT08k81qFFjeUGVyAOHie0MNF5+rEcxe9yH0ZQ+zbSxH63Io5+x
         msl8YsDYCWugBUp6JiYVRIT7hEWTivxKDp5FMuh6R1//C43Uiq7CU8xLqZMnfjOh/Neu
         E1iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698708; x=1797303508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+KszutHpsoEXYF32P8s5aQNAmGxCOzg73L9gFuK8OPg=;
        b=AzGsPhbRKen2bVXqG6v+O8/AOr6R7KzSMq5ADd3dThG41O+D6CSwjcagsRrpdFPiny
         Yba81HLvuK33Jh8+Qkdvda4U77P8VDpP4rNjvvz+bAIQj9mVaBYxn5Bj4WZ/rSGiHCH3
         XfwJOK148hr5AwT9m8lZt+x9IFcZ7xv7ihqHiZ/2u4O+GpMtApsBWaZnEx8R/So8wTyN
         d0UnIX4ESA5FE8omLNIEDHcM2/igRxmNA4fkXScEmfRWJlJU1scVblYktzfZLWlDRL1l
         i7Mccj3WEwjtCaUyN+Yl0k6tHFCG/FwCzHlxVHRHw8L08AuJ+0MgJGvCmlzUju82FiZE
         DRKQ==
X-Forwarded-Encrypted: i=1; AL+hErHaBAE3vUrgJWegy5wcE3EkJJDcvFnzfW2mRFzr+nG6gtNftuD5zobIChnu789dOaS1VZCIFHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Fo6PAHLx+f+RqUJsoIIj88tD+w4AlInHAVxUHUI7+4hb1tOeR
	ULA5Wus2TYxP0ezH/TOdSIu2v8JXexse8+8z1ZaQc5vCSyyaRP2xUoAc
X-Gm-Gg: AZFdTZeF7wI6tYFRUfMnn0mmkGrb73+5eZiy9A7f9o8rfQpWEWYiP3575TLvxvDVVdu
	fClk/w0SFiTUxnpqHi6PBLck5jEluKuZOpbW9q2dqSXTCjqO4VmDZ1UPgjmqY3oLeBDZoUgX3ZK
	SBdgQHxTCLgQ3O+B6V7EO2NgmPq8dwbG84Oi4erCE7XJjyX5J0Au0kVDzEd2Z4FktNaq3XSPVxm
	0z2IEbGPBEI5rWCbRs7yR7hYVWDrOAaxCvMqZx4kDtIVLgay59GM6A507c+gkn/Mwm8RQEPwsIX
	WJriyybEOSn4Y+GWQMX7HZI66M09AxY5On8BvlRIxYFBd2uzDae+/zV6ArGGBj/434cMpfXGVjo
	pgSqHE9ag2PgK5xfWB+Ns/vk8eyBK8HH+4h6hi8u2dt+ueoOUg4x6RpkoFNszdi38ywKwQ43o56
	UbVGhgA5reg8dWjyxHGBhK3uV2U6QeZ9L1WyoPj6BoEzkD4ASgWnFHs0u0G6aQNKNa2L/qkpiSg
	srLpCyR5/7QtdF/pNbhJintGZc1B+wIe2VO4nXjxKr+3tNqeRl3F2CSMrkqnXO9+lYxx41oXWEB
	ZL66IJml4Q/Y2jTZ
X-Received: by 2002:a05:6a00:4c17:b0:8a0:76ea:36a2 with SMTP id d2e1a72fcca58-8de2eda9b8dmr11160943b3a.54.1796698707880;
        Mon, 07 Dec 2026 18:58:27 -0800 (PST)
Received: from dell ([188.253.117.193])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12eb05d3sm6838079b3a.38.2026.12.07.18.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:58:27 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] dpaa2-eth: defer freeing S/G table page until after Rx processing
Date: Tue,  8 Dec 2026 10:58:21 +0800
Message-ID: <20261208025821.4134492-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179663113810.3307.12809491210474103851@kernel.org>
References: <20261207080748.3315082-1-0xbeac@gmail.com> <179663113810.3307.12809491210474103851@kernel.org>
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

Hi,

This issue was found by static analysis and manual code review of the
scatter-gather Rx page lifetime in dpaa2_eth_rx() and
dpaa2_eth_rx_err().

It has not been tested on physical NXP Layerscape DPAA2 hardware. The
patch was compile-tested with W=1 on x86_64 (0 warnings) and verified on
v7.4-rc5 in an x86_64 QEMU guest with CONFIG_KASAN=y by exercising
dpaa2_eth_rx_err() on a scatter-gather (dpaa2_fd_sg) frame descriptor.

Regards,
Yuansheng
