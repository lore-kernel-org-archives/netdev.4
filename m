Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922922;
	b=Qd+3Qmx1CU1MwE02IxYwBrwcmRZ9QkZRUDy9oz7gWMlVTibJ/YumED2HeFXVa3kSqWI7
	 YndoKJWM6UWYU9ExOSBmBoeaarYhPJco93GM6Twbn1jvsmf3PrKV5OYnEvXGSyoBeSKJu
	 R/r4smk54/D/eCuKrFDrPbbwCTzLIvAQec32zATTZrd1gld534ByoirsGK6/5oDv/+GWk
	 2KoYoepkRSu2BpyD/+W4PKVipuqr+Q5jP6ef2r5lYcH3I8/DjtbeYydGN444Je+Slf6g+
	 RHyrMhpb7L3J8O3syyUv9K6+VmovQs7BYUNXpY96/EnvAkkIRLGaA4VcPKLk/U4oOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922922;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rmrKWpATUMgS9VidW1Pl3WeaLkV/GsgnD/DPbmO+VcY=;
	b=4U9dyePf9T8R9UBcK4v0MnuEmMt7kLtg/JedMh0WW6MJW9rzUcbkHqKkh7uvRKJ00y0r
	 OmpPyLSTGVgbs3YkM474R5CNZdJ47u9Wb8tReksDJ9CakSrWnAMY8WMy7sc3NVaR0iaP2
	 pQnwyfdoB5tRHyeoISusYTQJieCKH1RLcrqG/mnWkd8NugScuiV/LVgjwlWusDYPtQiJM
	 +49ppt23p59KRXjteL/Ld4rwKVDZ/7FpDtQqn14gCuNDcaYkxTX9Ivb9enT9Zy+voPx8p
	 51NzeP2efmBW8LJEcV5grXgQ1fRLM1obJ9IDzC42k/EV7xlOVY9wxxHh3k5pZILcneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iTD03A/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6160A606A31F;
	Sat,  2 Jan 2027 20:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTD03A/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8E51F000C4;
	Sat,  2 Jan 2027 20:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798922921;
	bh=rmrKWpATUMgS9VidW1Pl3WeaLkV/GsgnD/DPbmO+VcY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iTD03A/SE6+7NlupjFVR3Kn6eNzhVotaGb/x7loybiKkXMuVPxoHUN/UgseN/FlNC
	 G/629hw3pQ8s4gotV50ParIl+65yL4rMpfBWtOsl3rQw/JadEi6/pmYLZ320DUxMku
	 Cf5BvG+reP56gaeKIp0atZtWuR6bAB5/vpulT7WdeycO1qbOSja9OsSOiv5+nWVtSh
	 U5QmRXxxcD5xGinm2Ev78DgvBaHgTOp3zU2zW8FVdr1H0xsFFQOzuOA9v5JaBv+7Hh
	 KNtg/0hn0lYkV608yse6VSUhaZ3raOgxCTnYTXwR/ha5HFcOD+AscGF8eYaaZnmV43
	 2MWrLJCuGHJEQ==
Date: Sat, 2 Jan 2027 12:48:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "illusion.wang" <illusion.wang@nebula-matrix.com>
Cc: dimon.zhao@nebula-matrix.com, alvin.wang@nebula-matrix.com,
 sam.chen@nebula-matrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 corbet@lwn.net, horms@kernel.org, linux-doc@vger.kernel.org,
 pabeni@redhat.com, vadim.fedorenko@linux.dev, lukas.bulwahn@redhat.com,
 edumazet@google.com, enelsonmoore@gmail.com, skhan@linuxfoundation.org,
 hkallweit1@gmail.com, linux-kernel@vger.kernel.org (open list)
Subject: Re: [PATCH v36 net-next 0/8] nbl driver for Nebulamatrix NICs
Message-ID: <20270102124840.44a9e8fd@kernel.org>
In-Reply-To: <20261219183426.3f2f75ac@kernel.org>
References: <20261218010807.4605-1-illusion.wang@nebula-matrix.com>
	<20261219183426.3f2f75ac@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 18:34:26 -0800 Jakub Kicinski wrote:
> On Fri, 18 Dec 2026 09:07:55 +0800 illusion.wang wrote:
> > This series continues and refines the previous v28 NBL NIC driver patch
> > set for Nebula-matrix m18110/m18000 (SNIC s1000) Ethernet adapters.  
> 
> I'll find the time to look at the code during the merge window but
> since we can't apply a new driver right now let's drop this from
> patchwork already:

Changed my mind, the commit messages are still LLM junk,
please clean this up.
