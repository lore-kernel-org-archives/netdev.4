Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869519;
	b=dpyRhoRWx5Ykr17Cb6LdnvF1q3l5HL5XW0RBU9K+sKINOReFR6NrBoDw8VoLn/BsoJLb
	 1JH08QeW3qPBfj2ufXy8FTaTHxxKJsaehfXblySsQ9R0m+VEKNymwk3pbEt7EqrdbD/1B
	 k1nvmFU+Ju/mGZy5xvCQsloGHLSNdYDOPKyPpAuGd1ORU4125lfTEiTCWJAcFjJazfCvr
	 POb4IvwS2KHbP4hjF3dCqax5vlGXddK/noj0kRx5eu20I+XA9hnQx4Ij/m7CDujLWYwa5
	 CpB1c8/uInsNs5wCNoguXzMCsA0RmdFFrLRQKnewnCnQqMkSEhlgf6RtD2wZnQ5DalA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869519;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/D0rPDz9FPyiPWBqJYTjKld/zt9DYdrIIqMR/fwQxBk=;
	b=v1zunFitDBzeEev4jrj1Yk7PM3i4n1G4ORjtVhRvN6dEyjW2hfgBLndOr8qzRA5+qBf+
	 dWimtdj2hFT3Eh921x7RVL4olZEBu/Y85O+qVXYN3Ct2Y+5DVz2XqpFORvqZPbBiHHtEe
	 G0nKcXEt6i3XNqIxyEtT+ghWx/RpinNBV3LyEEhNUmdIYH1oydBViYZHAlO01NJ8ggcR+
	 sny/T49F1XgBZFSmvwxuYt0e9bgIX3+u3MPmqY0k/enQVT+WLDfOB/AbLv5aajWEhQg4v
	 rrYK5JN6oX1SrnEY2hGcXIaqmFyFpCqc/WYV6GRZAeNGuGRPNQu1W0Qi2KmV+YxymMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtlqnzVe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A8A606A31D
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 02:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtlqnzVe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AFE1F00936;
	Thu, 10 Dec 2026 02:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869518;
	bh=/D0rPDz9FPyiPWBqJYTjKld/zt9DYdrIIqMR/fwQxBk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PtlqnzVeU0eGtKtMhxyBoIe/2Zj+OkfVf/ZhI7Hc848SLYGgkClC9ZRdMMa/kvHUy
	 imCps2mWYrVog2QKAlJtM14ChVWP6FcLY9nKizUCXBKHM8t4VuKNxb3BNwFP0L31ss
	 8FoLGBYXrlWVmazYlGiOVBU36tmV+zr8sAF+fWqHdn+hFVfEmwVqJMHIHsbTA9yl3q
	 rUVJicq15YDn3bbolziRH1HcLKS4fPmyy45R+VyyJTzdJfyO4XXyjYV46b2JaW/QO2
	 3lSP7cYOxcEUxLOVpwUnoXjz5wUmyeLU/rUutcCtppc4ECpLnHBZ+GXBtNnBQLpQHK
	 6qh23FJadsxwg==
Subject:
 Re: [PATCH net-next v2] netdevsim: add debugfs knobs to fail net-shaper ops
From: netdev-bot+sashiko@kernel.org
To: chenguang.zhao@linux.dev
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 netdev@vger.kernel.org, zhaochenguang@kylinos.cn
Date: Thu, 10 Dec 2026 02:25:17 +0000
Message-ID: <179686951767.3148.9460371893455684572@kernel.org>
In-Reply-To: <20261207082349.1017115-1-chenguang.zhao@linux.dev>
References: <20261207082349.1017115-1-chenguang.zhao@linux.dev>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new selftest driver_node_delete_failure_keeps_node
  (tools/testing/selftests/drivers/net/shaper.py) treats a partly…

--

netdevsim: add debugfs knobs to fail net-shaper ops

This adds three per-PF debugfs bools to netdevsim: fail_shaper_set,
fail_shaper_del and fail_shaper_group. Each one makes the matching
net-shaper driver op return -EINVAL. It also adds four tests to
drivers/net/shaper.py that drive these failure paths and check the
resulting hierarchy.

> diff --git a/tools/testing/selftests/drivers/net/shaper.py b/tools/testing/selftests/drivers/net/shaper.py
> index a53316726f694..ac5ee9e3783df 100755
> --- a/tools/testing/selftests/drivers/net/shaper.py
> +++ b/tools/testing/selftests/drivers/net/shaper.py

[ ... ]

> @@ -1338,6 +1399,233 @@ def dup_leaves(cfg, nl_shaper) -> None:

[ ... ]

> +def driver_node_delete_failure_keeps_node(cfg, nl_shaper) -> None:
> +    r"""A driver node-delete failure keeps the node after its leaves move.
> +
> +        netdev                 netdev
> +          |                    /    \
> +          N      del N fails  Q      N
> +          |
> +          Q
> +
> +    net_shaper_nl_delete_doit() runs net_shaper_pre_del_node() before
> +    ops->delete. That reparent is already committed when the driver
> +    delete fails, and __net_shaper_delete() does not roll it back.
> +    """

[ ... ]

> +    _arm_shaper_fail(knob)
> +    with ksft_raises(NlError) as cm:
> +        nl_shaper.delete({'ifindex': cfg.ifindex,
> +                          'handle': {'scope': 'node', 'id': node_id}})
> +    _check_shaper_inject_error(cm)
> +
> +    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
> +                            'handle': {'scope': 'queue', 'id': 0}})
> +    ksft_eq(shaper, {'ifindex': cfg.ifindex,
> +                     'parent': {'scope': 'netdev'},
> +                     'handle': {'scope': 'queue', 'id': 0},
> +                     'weight': 1})
> +    shaper = nl_shaper.get({'ifindex': cfg.ifindex,
> +                            'handle': {'scope': 'node', 'id': node_id}})
> +    ksft_eq(shaper, {'ifindex': cfg.ifindex,
> +                     'handle': {'scope': 'node', 'id': node_id},
> +                     'parent': {'scope': 'netdev'},
> +                     'metric': 'bps',
> +                     'bw-max': 10000})

[Severity: Medium]
Should the selftest treat this state as the expected result? In the core,
it looks partly committed and internally inconsistent:

net_shaper_nl_delete_doit()
  net_shaper_pre_del_node()
    __net_shaper_group(update_node = false)   <- Q committed under netdev
  __net_shaper_delete()
    ops->delete() -> nsim_shaper_del() returns -EINVAL

net/shaper/shaper.c:__net_shaper_delete() {
    ...
	ret = ops->delete(binding, &handle, extack);
	if (ret < 0)
		return ret;

	xa_erase(&hierarchy->shapers, net_shaper_handle_to_index(&handle));
    ...
}

Nothing on the pre-delete path decrements N->leaves, because it assumes N
is about to be erased. Only net_shaper_nl_group_doit() fixes up old
parents, through its --tmp->leaves loop.

So after the failed delete, N stays in the hierarchy with no children but
with leaves == 1. Normally the core never keeps a childless node, because
__net_shaper_delete() removes the parent on !--shaper->leaves.

The stale counter also carries forward. net_shaper_parse_info() copies the
stored shaper (*shaper = *old). Grouping a queue back into N by id would
then give N->leaves == 2, and deleting that queue only drops it to 1. N
would never be removed automatically. The leaves-based cleanup in
net_shaper_set_real_num_tx_queues() would miss it too.

The retry at the end of this test re-enters net_shaper_pre_del_node()
with shaper->leaves == 1, so this early return is skipped:

	if (!shaper->leaves)
		return 0;

The xa_for_each() loop then finds no children. __net_shaper_group() then
calls ops->group() with leaves_count == 0. netdevsim accepts that, but
would a real driver?

The test only compares netlink-visible fields, so it cannot see the stale
leaves counter. Suppose the core is later changed to make node delete
atomic, either by deferring the reparent until ops->delete succeeds or by
rolling it back. This test would then start failing.

The accounting gap in net/shaper/shaper.c looks older than this patch.
Would it be better to describe this as a core issue rather than the
expected contract? That applies both here and in the commit message:

  "A node delete has already reparented its leaves by then, so the
  leaves move and the node stays."

> +
> +    # Clearing the knob lets a retry remove the node the failed delete left.
> +    _write_shaper_fail_knob(knob, False)
> +    nl_shaper.delete({'ifindex': cfg.ifindex,
> +                      'handle': {'scope': 'node', 'id': node_id}})
> +    nl_shaper.delete({'ifindex': cfg.ifindex,
> +                      'handle': {'scope': 'queue', 'id': 0}})
> +    ksft_eq(_dump_shapers(cfg, nl_shaper), baseline)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207082349.1017115-1-chenguang.zhao%40linux.dev
