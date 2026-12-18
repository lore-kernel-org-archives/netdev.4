Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797624398;
	b=zO1wwi49V/VcaQyZuJhbdM2Snir4WkUKeB49iBQ9oD157ow/ZlHGP/ou+ZzhatacVYVM
	 BCisfDas3LmZExmwt1c6Q7Is46DU0G1dp7PdTfVhmKDlBSMk1EoUWygr5fujeMFoOAHgt
	 ItAlUxkArxYItvIMYXrZeHnDF5vSh4Lzj1owSUFCdl4Yj2FPku8VhzDoV0lOWJpvH2Yvx
	 irGKcCzTLrfjIjckPz1FOX5dL618KV0KkA5zPtzafyWsM52npTUzbahsuvSxaY89hEA+v
	 ER926elGH/5MahdUY+ba6Hx3OT1+YRZScMDSrdRFCCDWfqcUFTZPPgyOiqswomLmbZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9L+9a1N34mCeQ426w85Ka0RdiTehalpYJSk0gVFLvDE=;
	b=3kweVqXFn48YEscB/dJjxOH4f03iIleNFUh/vcXaxTO0ZCgXB7aQ6YWiWPVA+2a2ke3u
	 2WrS87fz7bbwrlkygToGp7MKspbVdDK0yvwC3Oz4DsHZkGcLuUyaaa/Mf7o5/SRPud2QB
	 gxiRmnCfO/wFSIstzHu23cS9JZ0z/0o8u0nz5NDiwyPYmcoASE5mjT2ouaCW9leDwj0Vh
	 8yZ5EoJkLThqyi0n61BrRbSzux6iBj7CeqLAnOWW2/nT1HLrZEs8gDdCAMEfvp6omtqi6
	 vlAX0hao6+31cCy1U/AQN6yE4szK5BiXQSCdqPWWVm9CkZrq20HjnGYaGFLPziXg2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EjGWn66O;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DCE606A337
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 20:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DCE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EjGWn66O
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a7d3639f5so418881085a.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 12:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797624397; x=1798229197; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9L+9a1N34mCeQ426w85Ka0RdiTehalpYJSk0gVFLvDE=;
        b=EjGWn66OHh7UsgBTcIpm2mJ1YdgKy3lmJtTDvrMbwsBzc+RCTPIUBs4m/etQc/DWLa
         cOoCRqx5kI29r502M6Bvq613tjGLECPio3ayykD+zqMhepPjMZn774nM0j8WiSkj6nGW
         ccg7/FEsYZp0f3GfgVFLMfZUBNsSAxH2DGyLw8CUxaf+tCTSzW78O1MXo609hiIHu77n
         +dq8/3sIeoeGHljsf6cSi6NKCh6F0rSlsHokO5DcaK/rrPpU8KjYrznnlpl+Fa/Gti/s
         67ZkT7kTqqLdxPQwCnanvP1HjQLDbDEzSxXpMqikRc0g22spY7Ap/J3RdGbz5Nx87Mgr
         bwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624397; x=1798229197;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9L+9a1N34mCeQ426w85Ka0RdiTehalpYJSk0gVFLvDE=;
        b=YMi+Mo0/MzLuCjWUE5wFHCvDKofjU57FWETIemUbcjno1EW//bQDGbhx+196pJ+6Ks
         F40uFwKjjRgR0VvffkKRUD9ymxgSycbjv9uOkR4VZVn/CZmRL7IH2Uqwf2hKVbFNpTnA
         gB3003KOu1MGzoBZkctQPhCp+bhCFzc0Z59Gv5kRLY1sPIGjJalRbb5sVqyXg2idj/nW
         FlLEVuuH0NggquPOHROP9XrGJMGIIF5NBVbdrY+QFZEQtieHHxtW16TFx+ADjtMLCu8v
         GRo0B0SMqSQDyVpa5I5n+/V41jnNz4+Fukf2HjakukfTdfzuIXDxu+23huLEV2Zq0u7F
         6Xew==
X-Forwarded-Encrypted: i=1; AL+hErEtZnzsQH1M0EHEIEMiJnLRumgY0ipp3ieXwjfGDYkzp9931DWUfqNojr8rUPnz6GU6t5mL7VY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIoEBGvldBvucgUOjlnKaN+9uD5EaTbxjuZ5hMEAurYFbCNS+3
	W8IufEBt/KNtpqxGygdUENFiCuEDqIcl8qqSywtQYk/Afk0SJ8VEo3WOQQ7pI7jNtP0dRkXtZRl
	jcLdRqODY7Q==
X-Received: from qkij3.prod.google.com ([2002:a05:620a:3:b0:94e:daab:5cff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4d89:b0:94c:9bd1:2f0c
 with SMTP id af79cd13be357-94f120f3306mr789672285a.51.1797624396812; Fri, 18
 Dec 2026 12:06:36 -0800 (PST)
Date: Fri, 18 Dec 2026 15:06:36 -0500
In-Reply-To: <20261215-194226-re-c732d033@iav.lv>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org> <20261215-194226-re-c732d033@iav.lv>
Message-ID: <willemb.10497252ac82b@google.com>
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
From: Willem de Bruijn <willemb@google.com>
To: Igor Velkov <iav@iav.lv>, netdev-bot+sashiko@kernel.org, andrew@lunn.ch
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com, 
	xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Igor Velkov wrote:
> On Tue, Dec 15, 2026 at 15:25 +0000, netdev-bot+sashiko@kernel.org wrote:
> > Does RTL8211F-VD still lose INER the same way?
> 
> Likely yes. I have no RTL8211F-VD board to test it on; the note after
> --- offers the same write for VD to Karl and Clark.
> 
> > Does this patch fix the regression from that commit, or only one register
> > in one PHY driver?
> 
> One register in one driver, on purpose. Re-running phy_init_hw() after
> the MAC resets the PHY would change resume for every PHY behind stmmac,
> and I can test that on one board only. The Fixes: tag names the commit
> after which this PHY stops getting INER back.

The testing aspect makes sense.

But this does sound like this is papering over an issue in the wrong
layer. "With MAC-managed PM phylib does not program it again". Should
this be solved there.

If this is causing real reported issues for this device (only) and a
higher level fix has obvious risk to untested HW, then we can take as is.
