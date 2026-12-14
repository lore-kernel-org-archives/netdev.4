Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235828;
	b=BBib0Omj9gkYHAV6FoAJ/3geuGkKUxYxDEjuMW4d1krjwqPl9yvxkUGy7dg6KU9jGhUo
	 XXpuMDcwn+n1Ckg9ByC/alrpUPXMVHqh3bc5JZ8GrtCkXqCFyGsQ3Lw+/16xTQ2SCDUml
	 maCvV0sHHGhrCUsBBsF4pkBinYTqPRtLAG6EE/kYAoXtzAUmPuOi3NBh4lswcaCOM7jZ5
	 PGMcxSkJJRogW0YfxvYM7sp/yfLzLdiIGrvTZleamHasRrDX1UVNuLV25wcnD5LtbS8Ns
	 Zv9ncnrNW1gcesgLe+qeysp4wPG2qrvpM5mI2DEO6f2wTC79TgCsnKFMYrPW+jXSPMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235828;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nHA99uQTCm18SCN/A0I1FJOCOLrK1NB/Kun4e3rzVjo=;
	b=W/Tr8Jp2UHC8Nk6RJPIzJ3FTUKyu+t0j4U6wIkaYTJDD9HP6QGiycQPAxl7djZU40CoG
	 G2DGnWK97CTO5VCCXPqdOheHiae2rn0anm5kVuUS5DW+qj+hhCEQTZMEiDx5i7x95E3iS
	 Dq/0jWA2Pkwa7laVMBLsPjxZKrq8NnqCXQx2PehZ6VHkTvdUq9ltfDlIprsAvoaT9Ym1y
	 VPHezYE5KF0+RNw7EO1WeuRO5vgPQyVT3T8HJN/cKhfcYZxhAeUi/qQqWjvT/E47G7iXu
	 6rFYnq8VTOpMX+kKHTkzuOFzRTEYLDacc+a/RyvL8EwYptyh+OcZchCcsDUZtF+EEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ET9lgp7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98D1606A331
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 08:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ET9lgp7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA1391F00936;
	Mon, 14 Dec 2026 08:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235828;
	bh=nHA99uQTCm18SCN/A0I1FJOCOLrK1NB/Kun4e3rzVjo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ET9lgp7F3+rv99uuIYZUJxOsy0CYcJU5OQWcb1eJkKP4GKgvsVXNjtTaQm1qal2vQ
	 +q6YFYwU53SlrvfMJBD9sV3u9bJwaW16mSHMeoo/z69yMKznMmsUUMwMEpNhqADB+L
	 gSH/Er/DCjuiLjgldbYP+q115qHRYSiN9KWxY4SjB+DzamlUD4NV+tHVdCgkOzWW6p
	 w/oT7mHUaGJczLtStCqw6ocmPwA+47GQ9dCGpqbCAEjLF9dcfVLHKHW1B263slyQX8
	 BLURRxBzns4wBx2rqJvBL0V13RPUbP5pX6WkN/4nJNlV9K7mVWmolfXUQgwrT4TW9U
	 jdvxdJIh24N+A==
Subject: Re: [PATCH v4 2/4] net: thunderbolt: Stop queueing Rx buffers if
 allocation fails
From: netdev-bot+sashiko@kernel.org
To: westeri@kernel.org
Cc: netdev@vger.kernel.org, YehezkelShB@gmail.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, Sanath.S@amd.com, Basavaraj.Natikar@amd.com
Date: Mon, 14 Dec 2026 08:10:27 +0000
Message-ID: <179723582746.3136.17574675823606240837@kernel.org>
In-Reply-To: <20261210073029.202930-3-westeri@kernel.org>
References: <20261210073029.202930-3-westeri@kernel.org>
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

- [Low] The new comment in tbnet_connected_work()
  (drivers/net/thunderbolt/main.c:704-706) says "The local_bh_enable()…

--

net: thunderbolt: Stop queueing Rx buffers if allocation fails

This patch changes tbnet_alloc_rx_buffers() so that it no longer frees
Rx buffers that are already queued in the hardware ring when an
allocation fails. tbnet_poll() now keeps polling to retry the
allocation. NAPI is now enabled in tbnet_connected_work() after the
rings are primed, and disabled in tbnet_tear_down() before the rings
are stopped.

Closes: https://sashiko.dev/#/patchset/20260902082128.1148463-1-mika.westerberg%40linux.intel.com

> diff --git a/drivers/net/thunderbolt/main.c b/drivers/net/thunderbolt/main.c
> index 7cda0f70a1f87..3cec554c41554 100644
> --- a/drivers/net/thunderbolt/main.c
> +++ b/drivers/net/thunderbolt/main.c

[ ... ]

> @@ -691,7 +698,15 @@ static void tbnet_connected_work(struct work_struct *work)
>  
>  	ret = tbnet_alloc_tx_buffers(net);
>  	if (ret)
> -		goto err_free_rx_buffers;
> +		goto err_stop_rings;
> +
> +	napi_enable(&net->napi);
> +	/* Unmasks the ring interrupt if it was masked. The
> +	 * local_bh_enable() triggers tbnet_poll() to run immediately.
> +	 */
> +	local_bh_disable();
> +	napi_schedule(&net->napi);
> +	local_bh_enable();

[Severity: Low]
This isn't a bug, but is the comment accurate when threaded NAPI is
enabled for this netdev?

Threaded NAPI can be turned on through /sys/class/net/<dev>/threaded.
In that case napi_enable_locked() sets the threaded state:

net/core/dev.c:napi_enable_locked() {
    ...
		if (n->dev->threaded && n->thread)
			new |= NAPIF_STATE_THREADED;
    ...
}

and ____napi_schedule() wakes the NAPI kthread and returns without
raising NET_RX_SOFTIRQ:

net/core/dev.c:____napi_schedule() {
    ...
	if (test_bit(NAPI_STATE_THREADED, &napi->state)) {
		...
			set_bit(NAPI_STATE_SCHED_THREADED, &napi->state);
			wake_up_process(thread);
			return;
    ...
}

So local_bh_enable() would not run tbnet_poll() in that configuration.
The poll that unmasks the ring interrupt through napi_complete_done()
and tb_ring_poll_complete() could then run after
tb_xdomain_enable_paths() has returned.

Nothing seems to break today, since the ring is already primed and the
NAPI thread will eventually poll. Could the comment be reworded so it
doesn't promise that tbnet_poll() runs synchronously here?

>  
>  	ret = tb_xdomain_enable_paths(net->xd, net->local_transmit_path,
>  				      net->tx_ring.ring->hop,

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210073029.202930-1-westeri%40kernel.org
