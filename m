Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088300;
	b=XF0ho+eoDJJgvOxrUdFnOlosKnNjgKOjbPLNKHvM8IrqIezhJJHypCzT0rUm4JNGq/jJ
	 9MztKtbKjw2Suq7Vp5VJ0Wrw07nU+2vwsy9H2cqYQLroQ1RInmsx+sdNLq1nsGVjcZ8C+
	 tOT6a8el+WkmtMJQ61DbFtq+6xZwNRMq6fdb+4Yw71LfcxwL4sXq7WkBHbH1JwSbugi0R
	 X3VjT1WOM9dGGpGY+4nX2oLzlk008mu9vMhZXJkiHEI8Vu7dGKQf66Yq8k8eSvupO9LCo
	 hlCR7rmvd3NI0b3toAyOckAalNEMhjkiQQCoP1T6XZwP8WlENi7XQ5N1ud4HqJkMZbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088300;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uL9S1NSlTH3RkjjKIwU8YXJSBGCtGy0Q+oCWIe42ohY=;
	b=qmX0nv0/A2ONxhr9+L9a6fdvSLiAohkKpRHShxL90/16hKQEh1PnB2gWCeXVzIOgls0u
	 HAU75ROAfmNjNczBcMReHDYC6SvvNTgPRVf6yV8JrenNJ6z4HCFxm5KInTDXfcU+mk2tP
	 YH56RBjLiw46JmmMBTxKol+Qop9oUTO9BMQLeF1Pi5pkVF32h2Czuvx53ZNfaYPHUP95G
	 W/uJJlrlhXpmgTdkleqiFveWEwBJKJKefT+CqLiqVZs0gsBhj7iRT/5nTlcr+EneINgFs
	 gQ1kQSlaG+UZmAZ67SrhwlmW/rjVCyYTGrdsfjYZBz5M3BBpD7mUzZc8+3lEP/lxFug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDyDquoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB7F606A32D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDyDquoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 942AB1F00936;
	Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088300;
	bh=uL9S1NSlTH3RkjjKIwU8YXJSBGCtGy0Q+oCWIe42ohY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dDyDquohSSuxS6z8ZqpMZSQsDfLZ3o9Yz5AgKF4s8fVBKZ4XoFzRrTo3wxCk4O4dy
	 75yX1e7OmT1MWeiXXrno+6+Vr7lkSeiR6+22gFsiOTP1Rfm5CxnEcGLA5A1Rf5D42O
	 rX8UnsB7r/uotCKOu149uZB2gWE9vu2fNreZ2ajV3V9GuCElCBrFWzZr3TBjmyPLD+
	 isMB6emeeVDzclQ4ip1Z5e5icevtn6VHA6SnCYp36UonZg0Gl5mFHL4xLoPnlZgjpz
	 8OCczhmlpkbg6FLaGKIv2/kumPalPuS3boHezFjUdYGbVmg6oKhb40Vr4/KuOAAulc
	 FeJdJGVdnwBvQ==
Subject: Re: [PATCH net-next v2 10/11] selftests: xsk: add USO cases
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:39 +0000
Message-ID: <179708829913.3148.17465925997201066680@kernel.org>
In-Reply-To: <20261208120959.1194255-11-magnus.karlsson@intel.com>
References: <20261208120959.1194255-11-magnus.karlsson@intel.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In zero-copy mode, `_setup_uso()` in
  tools/testing/selftests/drivers/net/xsk.py decides whether to run the…
- [Low] selftests: xsk: _setup_uso() checks capabilities after
  _setup_nic() mutations

--

selftests: xsk: add USO cases

This commit adds the USO and USO_MULTI_BUFF cases to the xsk selftests.
They send USO requests with Tx metadata and check the segments that arrive
at the receiver. xsk.py skips these cases when NETIF has
tx-udp-segmentation off or, in zero-copy mode, does not report tx-uso-zc.
It also turns UDP GRO off on the remote interface.

> diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
> index c24d30f77f433..3e0c78182ccd2 100755
> --- a/tools/testing/selftests/drivers/net/xsk.py
> +++ b/tools/testing/selftests/drivers/net/xsk.py

[ ... ]

> @@ -281,6 +294,23 @@ def _setup_nic(cfg, case, udp_port, ctrl_port):
>      return queue, _max_skb_frags() + 1
>  
>  
> +def _setup_uso(cfg, case):
> +    """Skip a USO case that the DUT cannot run, and turn UDP GRO off on the
> +    remote interface until the case ends."""
> +    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]
> +    if not feat.get("tx-udp-segmentation", {}).get("active"):
> +        raise KsftSkipEx(f"tx-udp-segmentation is off on {cfg.ifname}")
> +    if case.mode == "zc":
> +        dev = cfg.netnl.dev_get({"ifindex": cfg.ifindex})
> +        if "tx-uso-zc" not in dev.get("xsk-features", []):
> +            raise KsftSkipEx(f"{cfg.ifname} does not report tx-uso-zc")

[Severity: Low]
Could the capability checks in _setup_uso() run before _setup_nic()?

Right now _test() calls _setup_uso() only after _setup_nic() has:

- turned ntuple-filters on for both cfg.ifname and cfg.remote_ifname
- taken the queue out of RSS with ethtool -X
- installed the steering rules through _steer()
- deferred _restore_rss() and the rest of the teardown

Only then does _setup_uso() check tx-udp-segmentation and tx-uso-zc
in xsk-features, and raise KsftSkipEx.

Those checks are read-only and do not depend on anything _setup_nic()
sets up. The xsk-features lookup also repeats the cfg.netnl.dev_get()
call that _setup_nic() already makes.

As far as I can see, only ice sets tmo_supports_uso. On most zero-copy
capable NICs, every zc USO case therefore goes through the full NIC
setup and teardown just to be skipped. On a NIC with
tx-udp-segmentation off, all of the USO cases do.

The comment in _setup_nic() notes that turning ntuple-filters on or
off can reset the NIC. That could mean a link bounce on both hosts for
each skipped case.

Nothing fails because of this. Would it make sense to split
_setup_uso() so that the skip checks run before _setup_nic(), the way
_reserve_hugepages() does for the UNALIGNED cases? UDP GRO would then
be turned off on the remote interface only once the case is known to
run. The gso_max_segs check that the later "add a case of invalid USO
requests" commit adds to _setup_uso() could then also go before the
NIC setup.

[Severity: Medium]
Is tx-uso-zc enough to show that the zero-copy USO cases can run on the
queue under test?

tx-uso-zc only reports what the driver can do. netdev-genl sets
NETDEV_XSK_FLAGS_TX_USO_ZC whenever xsk_tx_metadata_ops->tmo_supports_uso
is set, and ice sets that unconditionally in ice_xsk_setup_metadata().

ice can still turn USO off for a given queue in ice_xsk_cfg_uso_slots():

drivers/net/ethernet/intel/ice/ice_xsk.c:ice_xsk_cfg_uso_slots() {
    ...
	if (!pool || !pool->tx_uso_supported ||
	    ring->vsi->num_xdp_txq < num_possible_cpus() ||
	    !ice_xsk_uso_ring_fits(ring->vsi, ring->count, pool)) {
		ice_xsk_free_uso_slots(ring);
		return 0;
	}
    ...
}

This happens in three cases:

- the XDP Tx rings are shared (fewer XDP Tx rings than possible CPUs)
- the Tx ring is too small
- the header pages cannot be allocated when a ring with a bound socket is
  reconfigured

When xdp_ring->xsk_uso_pages is left NULL, ice_xmit_zc() skips the
metadata path:

drivers/net/ethernet/intel/ice/ice_xsk.c:ice_xmit_zc() {
    ...
	if (xdp_ring->xsk_uso_pages &&
	    ice_xsk_needs_metadata_path(xsk_pool, descs, nb_pkts)) {
		pkts = ice_xmit_zc_metadata(xdp_ring, xsk_pool, nb_pkts,
					    &total_bytes);
	} else {
    ...
}

Each request then goes out through ice_fill_tx_hw_ring() as a single
unsegmented frame, with no checksum offload.
Documentation/networking/xsk-tx-metadata.rst describes this behaviour. It
also says that such a request is not counted in tx_invalid_descs.

In that setup, validate_tx_no_invalid_descs() in test_xsk.c still passes.
Its comment says tx_invalid_descs is the only sign of a bad request:

/* The kernel drops an invalid USO request and counts it in
 * tx_invalid_descs, which then is the only sign of it on the TX endpoint.
 */

The RX stream expects one entry per 1400 byte segment. Wouldn't the
zero-copy USO and USO_MULTI_BUFF cases then fail with an RX timeout or a
mismatch instead of being skipped? Nothing in the output would point to
the queue configuration as the cause.

This also seems to remain true at the end of the series. The later commit
"selftests: xsk: add a case of invalid USO requests" only adds a
gso_max_segs check for USO_INV_REQUESTS to _setup_uso().

Could _setup_uso() skip the case when the driver cannot use USO on the
queue? Two possible signals are fewer XDP Tx rings than possible CPUs, or
the driver's "USO requests on queue %u are ignored" warning.

If not, could the docstring and the validate_tx_no_invalid_descs() comment
at least document these conditions?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
