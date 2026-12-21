Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846047;
	b=5cRH0CGDlQEy+xvl/Ko6eDk/5djyDLZWqPvukbnNQzSTiLdmrz+97l6Pl2EXw/Sq2Khq
	 mxd3LsOgzAo/kI7VsBN0m9iHBy37iVOzyCsdSsQwuLwx4l1/ABUuoPDd39vUpT0HPheNh
	 gkggfV/p35Ziu7A4Ho38LeVTpElJJQ0S9LcGxJoJNdTyGPuybvyhTIBq4qCPRgno36AjS
	 euXOltOHm+yM+p6M3gpdMBiUdznXZRKxWgK2b8dcPca7k9jSF2AbjwmunmMcOfEc8AQe9
	 s2H+w9VSIHWafY5jO93IgxpAhbTCd8/54Jg4rtAYaCd61ZWjYxFV1F0LjpP/MuYywvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zZAO161+oh5R7PpkzUjLZjyEc1hSduqGR6B9I8Ru1HE=;
	b=0Gc87Bu6bosBjBJHzKte6yfCn4d1WI2UkQwSQbIbyqqb3mOn5pKYA4YJl/nACNP8oT8x
	 1af4ncdHGBHJ+W92ISzBO6BPKlspUW3nJZ0NLCl1LuOZ8xbdiHgBDQ37uIoF1J2wyF2h1
	 17yRU9c40VHeqy9MC99HuEUJ/dL8oCRja5jmQJ9RbTYBkoaltL4M0agDCy8w+9ParFDhV
	 XwrDuuXnE5e9/gc0gQVpwimQ7cv4CjhsDDvLZ1ST/JQJk/SWsP4oGdGJ28ugPXYmg1TP8
	 /9IUH9mpCVHwfxsFXEG2KxaWiWAD4r/DOyZR5zlN5ZPZp7b967Jcv/MichFxR+OQY2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTS3ADRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1122606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 09:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTS3ADRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55C491F000D9;
	Mon, 21 Dec 2026 09:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846047;
	bh=zZAO161+oh5R7PpkzUjLZjyEc1hSduqGR6B9I8Ru1HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PTS3ADRdGrlQO1TO1v5sUC71usRCneRsn+WyiEOGjEwbv76afaRyDYus6tBQISbBI
	 viBopsWlGDqw7N8u4S03HyW7MLVXkP+7h4i0rFdNpbdoFBLWPhZBT+NUSicY1lohg9
	 noXyhoLG5sdi43Xz6z3LUdN4z5SEbFgzvEA+gX8ifn3LnyMJ++1/j1oV+vNUyTGNpM
	 2Y8fIp1QO4PTKuOfC/J/7cS54Fiph83X1ZXY9jLd02npgssnBLvU9yr8U4zFGPIy5n
	 Krnoz9WS1mn3ZdypMlLUxqIRROcC9CDyzvR/OuCJh+/hp780Fj5/Y/zj7VZxrp7eAL
	 pMxzms+2ejbuQ==
From: Geert Uytterhoeven <geert@kernel.org>
To: julius@bairaktaris.de
Cc: airlied@gmail.com,
	aravind.iddamsetty@linux.intel.com,
	daniel.zahka@gmail.com,
	davem@davemloft.net,
	donald.hunter@gmail.com,
	dri-devel@lists.freedesktop.org,
	edumazet@kernel.org,
	horms@kernel.org,
	jiri@resnulli.us,
	kuba@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	raag.jadav@intel.com,
	riana.tauro@intel.com,
	rodrigo.vivi@intel.com,
	simona@ffwll.ch,
	tzimmermann@suse.de,
	willemb@google.com
Subject: Re: [PATCH net-next] tools: ynl-gen: share the policy of ops that take the same attributes
Date: Mon, 21 Dec 2026 10:40:41 +0100
Message-ID: <20261221094041.3166484-1-geert@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206230505.628389-1-julius@bairaktaris.de>
References: <20261206230505.628389-1-julius@bairaktaris.de>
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

	Hi Julius,

On Mon, 7 Dec 2026, Julius Bairaktaris wrote:
> With split policies every op gets a policy array of its own, sized up to
> the highest attribute the op takes. Every devlink op accepts
> DEVLINK_ATTR_INDEX, the third to last attribute of the set, so each of
> the 71 devlink op policies is an array of at least 185 entries, and
> net/devlink/netlink_gen.o carries 220 kB of read-only data, most of it
> zeros.
> 
> Ops that take the same attributes of the same set, under the same config
> condition, have byte-identical policies. Emit the policy once, for the
> first such op, and point the other ops at it. Validation is unchanged:
> each op still has its own maxattr and only the attributes it takes.
> 
> .rodata, x86_64:
>   net/devlink/netlink_gen.o    220128 -> 123872
>   net/psp/psp-nl-gen.o           1536 ->   1312
>   net/shaper/shaper_nl_gen.o     1792 ->   1600
>   net/core/netdev-genl-gen.o     2720 ->   2656
>   drivers/gpu/drm/drm_ras_nl.o    832 ->    640
> 
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

It was a very pleasant surprise to notice this size reduction in v7.4!
Thanks a lot!

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
