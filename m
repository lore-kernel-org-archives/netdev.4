Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124860;
	b=o9gxYi2YeIrJc91Ht74p5/JEPjztniogXhQM9gybMUDdMArtybaHFg15Ft0OgRoer9W2
	 72sdHtCKb5f1hodQaIEqRdKqscG+Y9Kl0ybLdYYs4ARmztHDciM5aCR0qVdBA4s523Rgs
	 kb1baygYlPuSxIdD1BpcOvfQuJKcvm7CT/9yaJ8cUeARdUpg5naDfpJRQ5EP//HBNOK8+
	 wOvRCOrm3U1j7cbZM1iU7Wxp3K0X9KBGA+a++p0AKxcp+c2WqfKCDO4esOP9Z8IJYUl20
	 qyLMLvcBbnvd910S3IqJh2PpdP8jICYaksKCeivhlsGHW668qrU55e9/ImBwqfZFvvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124860;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=coTANBFRpw+s0/oTBxZqteUm7ulLPI3swXYlC9epNbM=;
	b=H03tzNPq8L8+xslVCxJRtFzwgqICmz8oxBvwrfuCUi4b2NEE+fKKjUboufuS3n+cTMKo
	 EzGzmoGLpD8ng3VSNRvSlDb23YO/4zUSDYkPYFTdZ88sNov9ehENNqT79iVOuVcCPZ90m
	 f2inaCNk5cJJZZIjqLQQtPqzb7XRX0+TGfhBOvOLejGITPc4ybrquOoFXhlUAYqkTUBlT
	 +jEYzgZTz56cz+mBNP88f1xvwKAI4UCtCMNn1ovCTS08OewGuCnbT8MvrYNJA+AgxBHsg
	 kxx3aiFM80XsbNXPH9iYXdaquqqZzQqGa38f9jA0x6Vfu7QtMURdZcuoNajfFiCPSyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foXTFuHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E67606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foXTFuHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952081F01563;
	Sun, 13 Dec 2026 01:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124859;
	bh=coTANBFRpw+s0/oTBxZqteUm7ulLPI3swXYlC9epNbM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=foXTFuHp+5Te7g5sNo8EWqBkH+mqT1QcxR5eYjk70kyhCH3rlndi6XK+n+WP2c+vm
	 jN6LWhP/iaoJW3bH84dwlB6Djn0X1SxkQ0tsKwKXv0zPsai/n8pFZwETqC91DAzJrP
	 Bcv/gC0bRyEpfdoC6Chki6qGW3ay1JDMNYK0ttepJWy7xuWWcuuqOXQzPzUvY8XXx+
	 dfTgcJGPk05CYEaCSJV0ij3JrGSAQ4Z+qyw7RRHP9FOdPpDY86SXguB/U99l1tb8cL
	 Pa6mDdTKbDN0PoCGAN8iOM/fm1lJ0/GHK5JNpW4VVTPj23TgrUhRadBOD8mdCmGmze
	 g8mWOH0TglVQg==
Subject: Re: [PATCH net-next v8 05/15] ice: rename ICE_MAX_RSS_QS_PER_VF to
 ICE_MAX_QS_PER_VF_VCV1
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, anthony.l.nguyen@intel.com, aleksandr.loktionov@intel.com,
 mschmidt@redhat.com, edumazet@kernel.org, horms@kernel.org,
 davem@davemloft.net, jiri@resnulli.us, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, andrew+netdev@lunn.ch,
 jacob.e.keller@intel.com, jedrzej.jagielski@intel.com, anzaki@gmail.com,
 brett.creeley@amd.com, poros@redhat.com, donald.hunter@gmail.com,
 cratiu@nvidia.com
Date: Sun, 13 Dec 2026 01:20:58 +0000
Message-ID: <179712485812.3136.12269678455113299136@kernel.org>
In-Reply-To: <20261211215053.87951-6-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-6-przemyslaw.kitszel@intel.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/ethernet/intel/ice/ice_vf_lib.h:22-23, this patch
  adds a comment to the renamed ICE_MAX_QS_PER_VF_VCV1 that limits its…

--

ice: rename ICE_MAX_RSS_QS_PER_VF to ICE_MAX_QS_PER_VF_VCV1

This patch renames ICE_MAX_RSS_QS_PER_VF to ICE_MAX_QS_PER_VF_VCV1 across
the ice driver and keeps the value at 16. It prepares for the next patch,
which raises the per-VF queue maximum to 256 and keeps 16 for the v1
virtchnl opcodes.

> diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.h b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
> index fa436b3b1eac2..4959ecee0c21c 100644
> --- a/drivers/net/ethernet/intel/ice/ice_vf_lib.h
> +++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
> @@ -19,7 +19,8 @@
>  #define ICE_MAX_SRIOV_VFS		256
>  
>  /* VF resource constraints */
> -#define ICE_MAX_RSS_QS_PER_VF	16
> +/* for "old" virtchnl opcodes that accept up to 16 queues */
> +#define ICE_MAX_QS_PER_VF_VCV1	16

[Severity: Low]
This isn't a bug, but the new comment limits the constant to "old"
virtchnl opcodes. At this point in the series it is still used for more
than that.

In struct ice_vf it still sets the size of txq_ena, rxq_ena and qs_bw[].
In struct ice_lag it sets the second dimension of q_home[][].

It also caps the per-VF queue allocation in ice_set_per_vf_res(), and it
sets the VF VSI rss_size in ice_vsi_set_rss_params().

The value stays at 16, so nothing changes at runtime. The follow-up patch
"ice: bump to 256qs for VF" switches all of these users to
ICE_MAX_QS_PER_VF. After that the comment is accurate.

Could the comment be worded more generally for this patch? Or could the
commit message say that the users outside the opcode handlers move to
ICE_MAX_QS_PER_VF in the next patch?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
