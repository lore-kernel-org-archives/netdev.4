Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776061;
	b=V2YfAXk8PF1e6ZZ2VUhA5Rr/YDwuEySgdgMLZvlF1uX2Hz23fD8BkVUelBWlqtqhl5RX
	 lpu0/2KSPEm3IYRXAqF4bbfbhpy3J8cPDB8/8jdHl9Oh+zfOW4IIny+8+FPIsbAjMN8Nf
	 UCPJCAryJ9Q/3ZfwM9vLup671nJHKp+uCC6r8VnKkAkECaNzyV9IveOEfCXlMPZ50pXzd
	 43dcAs8uzaQ5G1UchAR+dtvphe3g+JE20qQk6NxzclANqJXzOm1Vn5jf+LQ33fgyCYjiP
	 HQL1nLMY9LdjGA3j5S5QYD9Y3XY2yf3DtAz6cuxUdAo5gKEdygs8v0ZGtYJ91Nms15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776061;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ASlIK3LTx/rg02SGvMiZFxBbhxvE43mi+STtQn7yK+c=;
	b=JKsBt+Yw2XQBQm8J4C0TScCaBZ4toXe2OnkfiWbJmwCo8eyZ6FdTE0JagNfACliskIue
	 dFvUEvDW/yxFKnQkbK/rLwWxgZmrm89iw0x1I8zo10NeZU+QMnlpg7SW82xAYoX828LB8
	 8NeCDKyX7Sp8DrXNuHHJOwuoGse0JqKQPNdRP1ruylLngv+8xrSoeHToCgs93enY2SHoc
	 NgyNuW0Xkh1qfs4r+wRNDh/5Q1tU5Tr34Z4FIaUyKKxEVCelhkVwUwYmEkGLaf94wM1Kv
	 +oQ7K7akO1N/ZEtcdcsgFJbtM99swpM9okQ3CnuyJR2NBz+ek7C2nh2Ac4MNw0lnevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec1+gA9p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84415606A333
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 00:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec1+gA9p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9CDE1F0092B;
	Wed,  9 Dec 2026 00:27:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776061;
	bh=ASlIK3LTx/rg02SGvMiZFxBbhxvE43mi+STtQn7yK+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ec1+gA9pl5YEatbbAhqxp3id088EsKe8m3QyEYzO46UPyX5mP08GMJw+kiQQuQHv0
	 Wx2cYVZfhYXlVYHt3sYP2DB3UTbEYjAdmcKC0cnPPpBkH8M4TMF9p/LD9FqfmMNpd8
	 yDuGqAoDpIDAi2Bh0N+oGYWPdb2U4GUIdqWg3n6hQNQrVR/M+pxQzPGyG9hs2+UK3Z
	 otc18dGf/FxTJ0nRCTRJ6V1D53Jag27lZ7XR/zqs/auiLqOowZW5P2fRY82RIyaU6R
	 fd7VS6xSgA1EBdknkHwmFfeMb0InI1Lmbs90wrE0VGBdu9baJX/A0nmaUvQoE9E56V
	 mrZk3f5h1BFpw==
Subject: Re: [PATCH net-next 1/3] net: store the address length in struct
 netdev_hw_addr
From: netdev-bot+sashiko@kernel.org
To: yuyanghuang@google.com
Cc: davem@davemloft.net, aleksandr.loktionov@intel.com, andrew+netdev@lunn.ch,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 sdf.kernel@gmail.com, willemb@google.com, netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 00:27:40 +0000
Message-ID: <179677606025.3148.10538818654870977374@kernel.org>
In-Reply-To: <20261206062639.1384561-2-yuyanghuang@google.com>
References: <20261206062639.1384561-2-yuyanghuang@google.com>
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

- [Low] The commit message's reason for the change is wrong.

--

net: store the address length in struct netdev_hw_addr

This commit adds an addr_len field to struct netdev_hw_addr. The field is
set in __hw_addr_create() and in the cache refill path of
__hw_addr_list_snapshot(). A later patch uses it so that lockless RCU
readers of dev->mc do not rely on dev->addr_len.

> A lockless RCU reader can still walk the old entries after the flush
> and see the new, larger dev->addr_len. Entries come from kmalloc(),
> and only addr_len bytes of ha->addr are written, so the reader would
> copy uninitialized slab bytes to user space.

[Severity: Low]
Is this description accurate? The only allocator of struct netdev_hw_addr
appears to be __hw_addr_create(), and it uses kzalloc():

net/core/dev_addr_lists.c:__hw_addr_create() {
    ...
	alloc_size = sizeof(*ha);
	if (alloc_size < L1_CACHE_BYTES)
		alloc_size = L1_CACHE_BYTES;
	ha = kzalloc(alloc_size, GFP_ATOMIC);
    ...
}

So all of ha->addr[MAX_ADDR_LEN] starts out zeroed.

The other place an entry gets filled is the cache refill branch in
__hw_addr_list_snapshot(). Those entries come from dev->rx_mode_addr_cache.
That cache only holds snapshot entries that __hw_addr_list_reconcile()
spliced back, and those were also created by __hw_addr_create().

That means a reader using a newly enlarged dev->addr_len would see zeros,
or leftover bytes from an earlier uc/mc address of the same device. It
would not see uninitialized slab memory.

The visible result would be an address reported with the wrong length.
That still justifies storing a per-entry length.

Could the commit message describe it that way, so the patch isn't read as
an infoleak fix? Before this series, dev_mc_dump_dev() and
dev_mc_seq_show() held netif_addr_lock_bh, so the lockless reader the
message describes only arrives with the later patch in the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206062639.1384561-1-yuyanghuang%40google.com
