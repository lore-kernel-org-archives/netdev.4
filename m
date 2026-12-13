Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124868;
	b=bp6/KbiBlOG5pAQt0SOGsyAGkQcGqBrScrT2eRGZbaLTJFR5QQHrXJkPWdJg4cnJcGl3
	 4r4PU/KLgNkgzRuGVvylwLt2+uJ+2KJ9kaCxow8/KzzDHnpmjTAyTWHpXQiGbZ0XlKhXQ
	 SmU6hrYnK7rzg0w0BspkYsLiRFezldnew+Eq25qUtYJlxeCTwOHbED7PiEJWA7os61ds+
	 TyRM+dyEcpxeYI91SJrcBGDFbDF04WjehlzeFXXsyabEKsnf7w1L4G37LO25Qpvr6voGA
	 KYMdEPmXagL1g6tP9zq62JES35sqy9qFXMJHOBXM+KH0W8x5qVU9Uzxexh16/CKYSgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124868;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ennCcU2EeS/xEZMJTKYP/CxeJIJQ8CEKH+dCAiFeEdc=;
	b=Xj5+d3Dtij2gjb/fDkexZUruomJ2rjdWgt8jL2xkkibZlxo3FkktevgK2ehQER085ukI
	 25cHwgN73Hjua7YXiHSildBbe+UazgEQJJMWiJcN7CG9CKCW9QdrbJSMtQBQLiheuhceG
	 jdSoQFqsIg44wF0Lbz5bfbILoqoje+9s2UJLnWGMiFGWZWNVpHeJjeaWtzk5yBeHGVC9y
	 DqspJvO5WUoYNnwL5Njyr3VDpVOoaycGrvQSuV/fHRrZQIvIsbHGnP9MluDf2NxGGimxm
	 zhmOZ1P6dj3zlV+K1TxtIQU/NTT9b/H5SiDRU/8BgxGinVrwB78v+pYdJC2t1BVxxeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7E3IeRi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1CE606A31A
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 01:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7E3IeRi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E4271F00936;
	Sun, 13 Dec 2026 01:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124867;
	bh=ennCcU2EeS/xEZMJTKYP/CxeJIJQ8CEKH+dCAiFeEdc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g7E3IeRiDL7ihN/39CQcowilbkA6PQhWaX/3GxWtaPgkitUjTQedNrdzfYu3smfic
	 37qaBZ1Q1JtGEgrfpj8uItR7iWjw1udUHyXqamEmmF0eD72KIxrQpdQbhBEF/X+xxk
	 Osb3We+DOoaIj2xLPPpchomU0K6267xuHmIzkjsfNUxLFL++4UF0vXANNTBKPQvc7U
	 NbvXfU2tgCIPh0TlHQhmjLfVwEaopPAbCwV4lqiHtZLhk9V/BJWcsT6Nq/6kbNVH4p
	 xQN1OAZt6FQQiB+osvT6AkhuBSwQYiFy3l17FLrnvcgXWzP01epVz13WteO1hRRCxH
	 R9NMIi0dWx2Zg==
Subject: Re: [PATCH net-next v8 11/15] ice: introduce handling of virtchnl
 LARGE VF opcodes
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
Date: Sun, 13 Dec 2026 01:21:06 +0000
Message-ID: <179712486619.3136.8313625207073884658@kernel.org>
In-Reply-To: <20261211215053.87951-12-przemyslaw.kitszel@intel.com>
References: <20261211215053.87951-12-przemyslaw.kitszel@intel.com>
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

- [Low] The kernel-doc for ice_vc_validate_qv_maps() in
  drivers/net/ethernet/intel/ice/virt/queues.c names the wrong structure.

--

ice: introduce handling of virtchnl LARGE VF opcodes

This commit adds PF handlers for VIRTCHNL_OP_ENABLE_QUEUES_V2,
VIRTCHNL_OP_DISABLE_QUEUES_V2 and VIRTCHNL_OP_MAP_QUEUE_VECTOR so that VFs
negotiating VIRTCHNL_VF_LARGE_NUM_QPAIRS can use more than 16 queues. It
also widens num_ring_{rx,tx} of struct ice_q_vector to u16, along with the
ring counts in ice_vsi_map_rings_to_vectors(), and allowlists the new
opcodes.

> diff --git a/drivers/net/ethernet/intel/ice/virt/queues.c b/drivers/net/ethernet/intel/ice/virt/queues.c
> index a8a2f5e5b3223..e8635236cb6c1 100644
> --- a/drivers/net/ethernet/intel/ice/virt/queues.c
> +++ b/drivers/net/ethernet/intel/ice/virt/queues.c
> @@ -1046,3 +1046,352 @@ int ice_vc_request_qs_msg(struct ice_vf *vf, u8 *msg)

[ ... ]

> +/**
> + * ice_vc_validate_qv_maps - validate parameters sent in the qs_msg structure
> + * @vf: VF the message was received from
> + * @qv_maps: contents of the message from the VF
> + * @msglen: length of the @qv_maps
> + *
> + * Used to validate VIRTCHNL_OP_MAP_QUEUE_VECTOR messages. This should always
> + * be called before attempting map interrupts to queues. If all checks succeed,
> + * then return success indicating to the caller that the qv_maps are valid.
> + * Otherwise return false, indicating to the caller that the qv_maps are
> + * invalid.
> + *
> + * Return: true if parameters are valid, false otherwise.
> + */
> +static bool ice_vc_validate_qv_maps(struct ice_vf *vf,
> +				    struct virtchnl_queue_vector_maps *qv_maps,
> +				    u16 msglen)

[Severity: Low]
This isn't a bug, but the kernel-doc summary for ice_vc_validate_qv_maps()
says it validates "the qs_msg structure". The function actually checks the
struct virtchnl_queue_vector_maps passed as @qv_maps.

qs_msg is the struct virtchnl_del_ena_dis_queues parameter of
ice_vc_validate_qs_v2_msg(), so this line looks like it was copied from
that function. Could it say qv_maps instead?

There are two smaller wording problems in the same block:

  "then return success" should probably be "then return true", because the
  function returns bool.

  "before attempting map interrupts" is missing a word, probably "to".

This wording is still the same at the end of the series, in "ice: support
up to 256 VF queues".

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211215053.87951-1-przemyslaw.kitszel%40intel.com
