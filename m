Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037271;
	b=jKhtvJjPEt8fzRuq12EGPUwmqi1Sn9fhfQiHSIAdjGDXn2uQBOYnJC25YdWn3nQ5AWhs
	 GZtA+BlA5jwgZp4L/QnjO9kWUAYX6yOO4d3q81Ta6ltMmTLKspgz3r/AjdlRdEH+ZT+Mo
	 6ymAoG2RZTIFjGqZt+dgUYVn/aZraApV4yjy4H7LbY6BSQrC0IAmx0z14Szwjksyd3Xn1
	 YRExqWgeSyVsoiegL9CjhD3A76IFvcUJMw+/r+A92k4EfJALGOqI453S9/pK3U0O84Qez
	 CruqBJGw760iQUh3wwqD7dBwfJK64p/j988abUOYdhM+NXY0PDdpXTJ/HCqbkEB7F8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
	b=MWWFi92s4XhFgFHxXCBTnmIwp1gue6nivw/bJElLcVvthruGdiTSXXE4baT0RxVQSs0b
	 gD10MGxYhkwcSZo9iewqRIYkbFUZ2AM+Mr3JFA3Ol9khCvehiegKNqZn93YyL99J4dZip
	 zB7Il9fat3FiAPjx+s6f7zWxr4x2LnJWhF2B5Rr3HCmkNCDvLI9VbhcpkJBPTi1bs/866
	 1aoNQdoLn9BcZaBPCzyVqMPVM+F1LLOH8d7KfV3EjA5AhZLpYraLoWVdpbSZNdthjzFq8
	 6QyV0qifSn2/gHuRaKpSbVZUsA8o4/NWNu1NrGm+9DlWMNYgeS085ywZVsUZvW2lvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf+7D3er;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93748606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93748606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf+7D3er
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389b2887035so1609965eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037270; x=1797642070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
        b=uf+7D3erkpCyxwK2W9Pa86tQqEkvxPMJUxPHhsvnzU/MsitYaC9oCPyjnlRVg36QQ3
         9MnLOi6A04V9NWA2t/u2BIybh/GbRyc9eBsindzzx4DursEDIFgihjfYSMwE6sN1MLu0
         wKXbwpkXLha41mcqkKAhc6piDH17qFavWRHjpK4SMT9Q0hYLYdr0EwZqtjylMJxpCHt4
         m5iZOMP+fS/cOkw7SGQo57bLh3nr4pz6puHI2467rvWz+1Uz4XK4LpwD57DVwuM6D2jj
         hew4JdsF0KOwTaEliy0qLfhEOdAX0oq/VQwM1SUglCyHt59TC4r9XHwF5X4ubNRFHtKh
         meeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037270; x=1797642070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0eqyxtM2pYJpSoH2rF+6gkVSLxh8okD9bXeOy3YuoBY=;
        b=d0jqAdkgJcp9LPEonCv9L2Ef/jLdhBIh9ldv1Q+SkOiXzSEEfoqWOFGXfcLBx1T3wM
         CxvlMhxb1GQRpRp1SkpIeTv3sTpZsBDFB1+ShRUpjsnWyHWGzFOxg30emgT0X8CICyfi
         qv6nuIQwJqkrug6jF4itT2c2j0ZLWxkCC0ac9gM4LxR2ItLGKoq35f+BuYu02zACFtMD
         raBduk6Xg0jIcB2MP+95MaIbZg83zBdreRHxnD1Z1nMFI5wX5wbkOzy7xeQsoaplC/nI
         70B3SY+vXIt5bKmfH3NuVCNS+JtmJFyf4C50s2CI1/7jUDe7qJ+S3NjCb2gBHgqT5O8g
         M7gQ==
X-Forwarded-Encrypted: i=1; AL+hErGd16LEHfXKuz+BsfIkLksTjzJknLhnffPonrWUpDbS2qjXKQjhnMHm8du4nAafGCoDhsfUCLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMXG6Qa1au+fAA2wvBIxzWMHSnnNQrgMax46yDIEQvvYoZMYwJ
	h5r+FcIk7t2pdCCrk1ghc4JpcO2VEQfPEpKstggINtjCxqsV9Krtty6L
X-Gm-Gg: AZFdTZdLOfsXRKm+eokT0h9lJrEuEW3XIOmgVhpZzdZ/ilDpUrQHWx1JxnV2cmiyjGh
	WpIQxkdDBF5zm3Jh7gpw+2iK3xpgUHb2sxF7k87g+pmH9tvjbzDOClzTO1rKRquDgoXwMY0Tcp5
	IpIAy43wuPWfS4sWH318G9LLYp1c4YzAtRpg/JiKglfq6faYP8mx4m34JnPuTRqD7GbJgh4Tbkj
	kYQfnnqou1/QxBrUXMw2XMvmpqViZA/42ycMbk39xdfPMFJ/VaKDYMbgPTPRPeLEzMVLMVGHPcL
	eltjYhjL1KWG9fk9w3Xo9AFNUqw1d9b6VDjmP6kuoqwlPjdDk1TBYwBkOUdIqzRBZZszsOCzZjf
	FN2a/RvmGsaRmArMH0jHDFT5eIG2XFapt3JIgn6IKYA4lWeyZFgbe1DlAedjbjrdZyIoigEhpW0
	btNBC0oqU2B661AlBdmE/jkPu+C483YC9+iMBA0cBCItTLs2w/sYCh5QYz3nxk0IapnAdVcaHMJ
	R71dxc9tKpwUyn1SiZmY0xxQJzk7/Qr0KAWcVRrFDB+2b2KcIMIjjP0yq/YREcb3I0SN+55uTkM
	WAZ061hGKgcn0xxmCCpFCyDk1CxEJNhzJvBcXzDbJNJ9cbO47CZGTXWSOaQ+HYwPqtwz0KNN6PH
	pDC/EFwF6fFv1HeW8wSZeexbyH6i8fs32KUjCn8Keypzv
X-Received: by 2002:a05:7300:4312:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-389e34ca652mr4065958eec.3.1797037269510;
        Fri, 11 Dec 2026 17:01:09 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm917732eec.11.2026.12.11.17.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:01:09 -0800 (PST)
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
Subject: Re: [PATCH net v4 2/4] net: mscc: ocelot: fix the error check of the bridged LAG join
Date: Fri, 11 Dec 2026 17:01:07 -0800
Message-ID: <20261212010107.3569639-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179695299519.3148.12469764889460580676@kernel.org>
References: <20261210010815.1596371-1-koralilgun@gmail.com> <20261210010815.1596371-3-koralilgun@gmail.com> <179695299519.3148.12469764889460580676@kernel.org>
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

On Fri, Dec 11, 2026 at 01:36:35AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The loop now goes past the first lower. Can it read a lower that is not
> an ocelot port through the wrong private type?

Yes, and on net/main the loop already does that for the first lower. v5
keeps the end of the loop after the first port, so this patch reaches no
later lower, and the ocelot series that goes after this one skips the
lowers that are not ocelot ports. Your software LAG case is right too,
and v5 fixes it: ocelot_netdevice_pre_lag_leave() now unoffloads the LAG
only for a port that joined the bridge, which a port of a software LAG
never does.

> Before this patch the loop always returned after the first lower, so a
> later member never got to fail here. Now later members run
> ocelot_netdevice_bridge_join(). If member k >= 2 fails, what undoes the
> members that already joined?

Nothing, you are right. v5 drops the walk over all ports from this
patch, so only the first port joins, as on net/main, and the patch
passes its error on. The walk comes back in the ocelot series, with an
undo of the joined ports.

> Since an unlink can't be vetoed, should the unlink direction keep walking
> all members and only report the error at the end?

Yes. With v5 only the first port leaves, as on net/main. The ocelot
series walks all ports on the unlink and returns the first error at the
end.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
