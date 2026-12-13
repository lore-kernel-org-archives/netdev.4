Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128136;
	b=opFtykrJUfghR2XRrwbz6V31yfEnpC/hxGt+SOcYzkt2z/pJ3pyGTszJPKIHbE+zdUvl
	 +pl/TL6J4r0hn0sS44ODWs7RZWgPcd7KTopQa/z+i+gUI0iQlQMULmuLJaK4u6hxZeCF5
	 U2spNDzp4AX1V3LzQsCstOhdjsSQ2rYOe5sEbB85L6ZdGGkbuM64u5SpdUMb2dj/Pl37a
	 Wnk7aBT4EZh1pGcH+7SXYCNzbp/GQrI7RHN2Vd0ikvWX4ZgDK9bRIWRaQWtmJ7RHOs49M
	 dMx/u9+sROPVVIYCuDFWvPS5fCP5lp0hrc5u8j1zjkFY9b5T8+Y2asCehKO1sxNcKbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
	b=Q2JrrMxivLOEUb/UHS6PZzbE4z/u4lI3MCgmAAoSpoQLYItlkufUciv8B8d/7p0X5RiG
	 kJH9loERNEIwyiJpBkiBP1cXrtUwjCe83gZKjxtn5EG0akVt6X74kh5B5L4k6Rv41dELN
	 rJRrL60LRxW6skHtCWIuQPvuLgxDMfuFG9l/AIc+gWBpJHyAyInujU12A0t4Ig2yMDLth
	 Qi+sqvFhJ36SyGMawrnw3mZgifeTCrilGzd7Skdcx5Chgy3d8SMVGAVRPtyhFOyzjQIy6
	 SIoiDePzl0v9MoAu8ozxXUMxxN/xwFsAKwQw+F+HIlD9F5BCE1Sf4n3FWteBT87UVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GNyiJuL/";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9278F606A325
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 02:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9278F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNyiJuL/
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so3323186eec.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 18:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128136; x=1797732936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
        b=GNyiJuL/zjX5JZrzwqEXZpkJr4mKP+5r9o6pnMnLvj2zi9AtDXGNuy9tEUfIv4H8Db
         w+ZICSDo/orcWqKZElIRcHRhsWVdKmTad4NQMoISrh0bGvHq80d8+QaRKP49vYn5pbsN
         vLYC723nY01L+6b66Wj3Bx5F/iwSKRtfmhVmv6Hvxcnjax23EEmMDe8oFUnraT7QfmNC
         MhR/tLjQ62uVGhdkKsKL6Wh90TlsI/XekhFgBFij3gNuaB/qwwUziYmqfSPZY+qNXQUf
         dEvoaGrWKo6Abju9xECZ2FfGxWTbjXff2z6NFjZRa4OPxTCUb1W6q4ZZ3B2coCEULn8T
         3kzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128136; x=1797732936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAPU1oxipYwgm6GVCflXaypeZJoCT7opyySfMd6+YV4=;
        b=dNURIgBXyqugwtm/TDttUqO/hAtAwg6mL5XCVDkTr5A2mfYBmlTAh9GCR+oaMazjmz
         4NXODWwyudgidjUGZqkC9di3nPqgqP4wWdWgG+/m7/x85hZXiw4zjMZDc/nuGOYuNU5g
         RfBcTXusnegsQHRFW89kFMLJKz2uL5qVWMN1hyWh9e0Zs+FdDlQBnmtgV1FmGeAgyJw6
         oK5MGV6JoSbG6VeDCez8iCLnJbWxurhgvfj9G2snrow/BizuwMNfaq21rmDR8i+Hdymr
         SrIcMjb3gy7jqkEI8bBFEKoe0ZNPsHrGphzGu7/NJNtii+Idr4FU4oDP6Cr3XoTuYJci
         A2KQ==
X-Forwarded-Encrypted: i=1; AL+hErGYEXZt6oyM9AuYWoCRffozpzC/24YX6lVXrh+nicXAlqx8NtODWs0BFiaBoVXDQtCrR6wq9jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV8G03HArSCRDeKBLuci2ndVcslI/9pVgJT3nel/0XadICF+Xa
	05JLsflYx7iEfVoSzIs+F+DOMKL5HpIGDI98gsx8sdrYute5fUnAtOOB
X-Gm-Gg: AZFdTZdYBl7j+qx6bIzIdEZ6Uilwi48sk0thKsf8nUUjGPiMYY4Ky7grJRas90aSpVp
	lS4B42xzV/hzOKmF+wYm3iqHPGOBJ+Euha6kMxDPlEnLblyZf8YCOaJ9S1z0YjsX4/B64YNGZwr
	Yj0XGX3Gen9YYRfpNjn0MWHAOwnjhHzbaUZU7ViFzVAtTidf67AT86Hb46QamTuLfchiXEWr17G
	9Ro4ZeJqw+nRJt58w27vOdzTn6Z37UwtYyy0WgQs12i8LZw6T+kpwKuxHWEOavGSB7mgLr9PfS+
	R9hbizLl4pZN6hpGwd0b1Ij8uo/G9Snn19G9Uacho/rVy3lhrjc1L5uvZYHsqw7Q9CYbl7U4xz9
	J+mPeCEwHpXb4N2F2fQLNjf8rVbqQrEEja3C9kBF+JTMXk6uQwL3xdZjcacs07UVP4Fpr60mEV/
	U+HcnTxRzdVHHMmRJiDEt3VU/ce1OCLiUxXagYgdGXXRPPOLA5ql3maTjIXoCtOTHWhf3rxxNXU
	sCJfy3jAstXYVChGZ6Rul2RAr72+mQZjre4XvoXjYLllwOQ74zOqh2WYwL8HtZPHyP8gzOYTCKp
	IwR1e7TKzvutWrkde9tNHxl+UW13+Qf/nD/A7aFC1zkaxlWpJLYDzjo1vlDsa4fyy1dGvh462wW
	rcwKlXgT4y9iOfQxYzbWy3Q==
X-Received: by 2002:a05:7300:7c04:b0:386:a728:6c11 with SMTP id 5a478bee46e88-389fc93a7c5mr2364149eec.17.1797128135494;
        Sat, 12 Dec 2026 18:15:35 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm19430533eec.15.2026.12.12.18.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:15:35 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: jiri@resnulli.us,
	razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew+netdev@lunn.ch,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v5 1/4] rocker: fail the bridge join when the offload fails
Date: Sat, 12 Dec 2026 18:15:32 -0800
Message-ID: <20261213021532.989229-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179712404483.3136.3017615111096687924@kernel.org>
References: <20261212010142.3570196-1-koralilgun@gmail.com> <20261212010142.3570196-2-koralilgun@gmail.com> <179712404483.3136.3017615111096687924@kernel.org>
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

On Sun, Dec 13, 2026 at 01:07:24AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Would the same guard as in ofdpa_port_attr_stp_state_set() work in
> ofdpa_port_attr_bridge_ageing_time_set()?

Yes. br_init_port() queues the ageing time with SWITCHDEV_F_DEFER next
to the STP state, so after a join that this patch refuses, it reaches a
port that is not bridged, and the handler sets the ageing time of that
port to the one of the bridge. The effect is smaller than the review
says: ofdpa_fdb_cleanup() expires each entry by the ageing time of its
own port, and the switch value only limits the period of the cleanup
timer, so the other ports keep their ageing. v6 adds the same
ofdpa_port_is_bridged() check to the ageing time handler.

> If the first ofdpa_port_vlan_del() in ofdpa_port_bridge_leave() fails, the
> function returns before it puts the internal VLAN and before it clears
> bridge_dev

Right, and it is older than this series: it needs a failed allocation
or a failed command at the leave. The check in
ofdpa_port_attr_stp_state_set() and the one v6 adds read the same
pointer, so I will send a separate rocker patch that clears bridge_dev
on that path, after this series.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.
