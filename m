Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415403;
	b=TIWuoO8RNLV/VK3oCT6JnupffOz2JwvVuAcMhMxeIvR+ZM80wyTBbsvl3r4JFkyNZBod
	 R3dIVsPV0JoeFwcaTexq/2W99HOK9bDUA5GQR0O8PUVrdo2nMxH9iNoeHfnfanOe6ygS+
	 uaZ4+B/Hi+QgHHV6QAuhwkamF+XzVCbkuL/1sOF+7qbU1gnVkT43ZZdTX3sGHP93OAvaz
	 Enks230f/v96/jwYMvArJk71lVLvXX5ukYlLzCbomFFpn+0zbqBI3mtjgxsOwFeh1Zp3k
	 Mlmwq12xzyZtS67aTPOOg9pLBQS1knm90/nasByDXboDOMSul+grD+8kdhMIstDGgjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415403;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2XZQLdEuRSs9cIbQ5G9b1ajx/T+h7kHpiOV5T29C64I=;
	b=bq3EhaDy8+Hba1dBODq2W0gFqIR+QWGM9FnZe6w42Fr+v34VlPFjdUiAsv0nVuMkWGW/
	 HjBdKjVq36qqQSEdxPPNNKZMA5peRCKe+ofppWcZTlsy702ELI22g8/rf31TZXy1Bzx3s
	 nknmJM1lZgxefmVx8USjXY+MiDDD3o1qQw2j2rycMkhcngek+1/vxA4hTfZUgiyvR3cjN
	 x80/RAHhSrJrca7wRcEnUxhcP3Cn9tLRfmPOKyO5UdP3dUvgShnUKADIELlB3LzkPE2J+
	 eLV7vWWe5iTKjdp/ssP/ou999/4Jw7rvA4Ds44kUAn7z1aSwJ9J8CCDRw7NsC2zFs2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMBaTh7D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19371606A327
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMBaTh7D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067D61F00936;
	Wed, 16 Dec 2026 10:03:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415402;
	bh=2XZQLdEuRSs9cIbQ5G9b1ajx/T+h7kHpiOV5T29C64I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IMBaTh7DEat/gCTOJTUS6F9TBv6xsq1kmAN6xwVV2XFFz+QoUj8k3bLRSkwNsA8/e
	 Wg+CR4UtOTIN1ob7Cg8+7vEah36VJh6IwESdr3XGh2+cxpQSyWSF/e8msjj7Jxh75i
	 xVAq+En1KYO9ItLUmL9bvPAxhhQaPXqWzz6UFXLYmtTMJi5Q/triphmkDiwQI0xgRk
	 GEr/xsVmPcKmVU2fFIUDCFWqfMD+ceznJuqmve0vOKavGknZoPfhK6nXWg5UCuIkYN
	 UKk4lZ0MOSI6ToxsEFsQSATe1FgWG/Ls+VlhLck77nPPUDQ35/jjAEiZFSeA9ZkIdn
	 gS+rcpTOpe6ow==
Subject: Re: [PATCH net-next v3 10/10] net: sparx5: report the offload state
 of trapped routes
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: Steen.Hegelund@microchip.com, daniel.machon@microchip.com,
 UNGLinuxDriver@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horatiu.vultur@microchip.com, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org
Date: Wed, 16 Dec 2026 10:03:21 +0000
Message-ID: <179741540156.3136.3889594020301639830@kernel.org>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-10-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-10-5f6325333bea@microchip.com>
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

- [Low] In drivers/net/ethernet/microchip/sparx5/sparx5_router.c, the new
  field `struct sparx5_rr_fib_entry::offload_fail` is never true for an…

--

net: sparx5: report the offload state of trapped routes

This commit sets the route hardware flags for each FIB entry the sparx5
router tracks. A route with an installed rule is reported as trap. A route
the driver failed to hold is reported as offload_failed, and the flags are
cleared before the driver drops its reference to a route.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> index e204e8a0f2554..63fd68758a722 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
> @@ -127,6 +127,7 @@ struct sparx5_rr_fib_entry {
>  	struct list_head fib_node; /* Router member, all fib entries */
>  	struct sparx5_rr_hw_route hw_route;
>  	struct sparx5_rr_fib_info fi;
> +	bool offload_fail;
>  };

[ ... ]

> +static void
> +sparx5_rr_fib_entry_offload_mark(struct sparx5_rr_fib_entry *fib_entry)
> +{
> +	/* Every rule the driver programs traps to the CPU. */
> +	sparx5_rr_fib_info_offload_mark(&fib_entry->fi, false,
> +					fib_entry->hw_route.vrule_id_valid &&
> +					!fib_entry->offload_fail,
> +					fib_entry->offload_fail);
> +}

[Severity: Low]
This isn't a bug, but can fib_entry->offload_fail ever be true when this
helper runs?

Only two places set it to true, and both destroy the entry right away.
The first is in sparx5_rr_fib_replace():

	fib_entry->offload_fail = !!err;
	if (err)
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

The second is in sparx5_rr_fib6_append():

		fib_entry->offload_fail = true;
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

In all other cases it keeps the zero value from kzalloc_obj() in
sparx5_rr_fib_entry_create(). So every live entry passed to
sparx5_rr_fib_entry_offload_mark() has offload_fail == false. That means
the !fib_entry->offload_fail term is always true, and the offload_failed
argument is always false.

The same is true of the new assignment in sparx5_rr_fib_flush():

		/* Nothing offloads the tracked routes now, clear the flags. */
		fib_entry->offload_fail = false;
		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);

Every entry on fib_list already has offload_fail == false, so this line
does nothing. The comment suggests it resets a lasting failure state, but
no such state can exist. The flags are actually cleared by the
sparx5_rr_fib_info_offload_mark() call inside
sparx5_rr_fib_entry_destroy().

The field's only real job is to act as a hidden argument from the two
error paths into sparx5_rr_fib_entry_destroy(). Would an explicit
offload_failed parameter to sparx5_rr_fib_entry_destroy() be clearer?
That would remove the struct field, the always-true condition and the
no-op assignment in the flush loop.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea%40microchip.com
