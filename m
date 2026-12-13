Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124858;
	b=F24LUg5NNEtsKmQiJ+udIoMOK4/+DsKwMBpL7KHbncA0B2Qg5Oj3YP5yc5xHBjSPGJ5u
	 MKlP3Gr5PJOQpPzq63ZUt5pZrVwUmBHmKvLFyfbYs9vybezGd2q1OUsbr0UWCT8VD+3Kp
	 wNltPiwQF5ZFMuWk+Ojenw7j/w63EAxaxU+M7NY5Nwafsu1LYVMQS9pvK1aZOY8uvXmv6
	 DsaJX26yTeTWGy0+LAf8PIRzP9lPDK1S3tUWwbP12jDrpi559HU0o6SKDS14+06N2xB76
	 EKyzets1kfFcwPCGYTdNy9legMaqwsmX3B+aMpn3xsdfYClQJ3QfRbYxIaZfXbdyQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124858;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0hcWmU0XVVy08gZPFVwDfUyeGc4POyOFZsy5gKpDiAM=;
	b=LMAn7tqrkdDdHNbwbCarLd4RYBwDT3T3b5nMnLZQfTVFuJN7fa4wPrBsuqu2Rh/snyGV
	 tGuuBU4cG7Z3224CTc54s0epkIs1tGqXAMm9wJAqtSKoKabROZV8ZOFfp6/aNsxWL3mYY
	 TEj9CYDZulBepbRQL+zXTCKjNqKz76kgudrnVVcAR74Npj5owF571tv08vmuVrb9CkUSm
	 kNr9Iuy5/qamFg8Py4inDc1gdZLwidbAos39FgyPxe3JArGeLeDI9nP12fTpsA7wautMJ
	 TWAjZ4AEqqNyk6Z1U0/X10P32YDGl2ZerkWYTxLcCmE+aQvsfMfHSZs58zShEICUWiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsFRpGJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE469606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VsFRpGJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B651F01562;
	Sun, 13 Dec 2026 01:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124857;
	bh=0hcWmU0XVVy08gZPFVwDfUyeGc4POyOFZsy5gKpDiAM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VsFRpGJkSEtGCbHcRykwoWAUGFV1zsgoSm9FDOwFn2JLI1bFngIkhXMDw6sSPvYb1
	 EtoNW9InMces9cE8vVV2qzSqc9N4wgeFHqr7SpzfiSmRw181QR2037Rpe5NeiZ7XUR
	 Tlnmz5PiqVwV/Y4flgypUmpd3vD9CzrIJJHVlCqti6avLItulTDb89xsFmleHtfiI2
	 L9RLkKfAE3XVyOpwT+tvPSBF/bxmf4MwWK/eX1dTs80g8zFcDvDDS9rOiPEWPjaj5v
	 PnxQFRoy25dnKMY2MkDmAesHpEW68H7i1EowPUjJiai35xVu9ULtKFR8NG0ug24Kt6
	 UjFaQViOEPPYw==
Subject: Re: [PATCH net-next v8 04/15] ice: add Global RSS LUT alloc and free,
 set LUT type in VSI ctx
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
Date: Sun, 13 Dec 2026 01:20:56 +0000
Message-ID: <179712485622.3136.5775865715213370927@kernel.org>
In-Reply-To: <20261211215053.87951-5-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-5-przemyslaw.kitszel@intel.com>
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

- [Low] The comment on the new field `global_lut_id` in `struct ice_vsi`
  (drivers/net/ethernet/intel/ice/ice.h) says it is "valid when lut_type…

--

ice: add Global RSS LUT alloc and free, set LUT type in VSI ctx

This commit adds admin queue helpers to allocate and free a Global RSS
LUT. It also fills the RSS LUT type and the global LUT ID in the VSI
context from the VSI for the VSI ADD and UPDATE admin queue commands.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
> index f614b9360f7bd..d28ff576a3427 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -367,6 +367,7 @@ struct ice_vsi {
>  	u8 *rss_hkey_user;	/* User configured hash keys */
>  	u8 *rss_lut_user;	/* User configured lookup table entries */
>  	u8 rss_lut_type;	/* used to configure Get/Set RSS LUT AQ call */
> +	u8 global_lut_id;       /* valid when lut_type == GLOBAL_LUT */
                                               ^^^^^^^^^^^^^^^^^^^^^^

[Severity: Low]
This isn't a bug, but the comment on global_lut_id in struct ice_vsi
uses names that don't exist. The field next to it is rss_lut_type, and
enum ice_lut_type has ICE_LUT_GLOBAL, not GLOBAL_LUT.

The code that reads the field in ice_set_rss_vsi_ctx() uses the real
names:

	if (vsi->rss_lut_type == ICE_LUT_GLOBAL)
		global_lut_id = vsi->global_lut_id;

Could the comment say "valid when rss_lut_type == ICE_LUT_GLOBAL"
instead? The later patches in the series don't change it.

>  
>  	/* aRFS members only allocated for the PF VSI */
>  #define ICE_MAX_ARFS_LIST	1024

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
