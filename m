Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150944;
	b=VjYfaOCddJCWK7l9zUETqEzSy1tf2qIuapmNsWUUBvP74NM2oyNSdWq9FRoZjFf6PvTd
	 wHnwmRPK5mAjuSCkwqBt53ZUnKb01S5B/wniA3rmQ/oaCiZpdP8D9Qq+44r7kxTVkcmAP
	 puZp4rYrtmxgADxkEIdNDpJ8UkT/DCIYoWgYxFr5McChTRp1uFW0JPVVq/CwPa60OIGKa
	 +X4CBC1ydaB5rt9+H8wp7j4+pVnmy19HRI3oj3O3jspwto9dxYyrY7++fMpbbLcXNUXSC
	 VdK3ZGCGcddFmc1rp/72aRXjQnzBiNzDXWsAfQJ0Jfp+xJJPGL39ErjZeck+I2gJlIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150944;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=U7UTOBT+biA0CrcvOtXV3Si8SRVlCO5X+4RfuqWeJjs=;
	b=lXhdJlCgr2XkzL1CFiFGIwO2SHtSajkGceeOvNhNeBFp7tSaTCkBQzptN0bRmSaIKRns
	 U+9uHpGqWvCLgIZAjY7Z2paXKg2bRTIyroeMzWORWahzI+Zr17ZBhmSlphWuXUo3Xx+l/
	 6crFEPiBTgZcQrdUYO2uS19rhVg0m8ixfkkifOEHTIJdYYhBTqzl9OG1EtRajKq3KMGi4
	 oXnldn+aFfFy4eE0KG8+HU/v8PipbyM07jVGs7hYxJp362RTAPi4y7SmtYqY876RSttTB
	 n6DmH33QoxgHsCnwdXQDxddIYbKhM2FTBLKV1UYGrIVz1+jBeedb6je5vAmf7G58KHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="akZ08p/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA73606E418
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=akZ08p/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70F3D1F00936;
	Sun, 13 Dec 2026 08:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150943;
	bh=U7UTOBT+biA0CrcvOtXV3Si8SRVlCO5X+4RfuqWeJjs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=akZ08p/D0YUKG05IDTACASIGSA91Rq5T9EHMYA5vE7XkV/l1V8u0U7ZcXbnqgIBND
	 QzeelLaylg4vIPEEaDXmciV/pj/jhMcdKFp1elHkUrz0iHe6r7sjXomDclJqMzCFJr
	 VwwTKhWVoOfmc93jG7r5FrwIuhEQ03hg1AZBOI+WMtC98clAm5NPrcVdRJg4wauZuW
	 hknOw3WXaLg3pVxGVQkkC/YUEqsTlvPfu6jWUqZzPuAKQWL39dIkKPMl0kUENt5IIN
	 KUBSVmexZxBz68fvydtAGT3e0teicoLQzxGPh89Dh6o37g3nzybUc124L2gfE17SrH
	 PgYyAKQWPas6g==
Subject: Re: [PATCH net] vrf: unshare skb head before pushing Ethernet header
 in vrf_finish_direct()
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: dsahern@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Date: Sun, 13 Dec 2026 08:35:42 +0000
Message-ID: <179715094294.3136.4859210818340624752@kernel.org>
In-Reply-To: <20261212083208.1279467-1-pointerliu@126.com>
References: <20261212083208.1279467-1-pointerliu@126.com>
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

- [Medium] The commit message does not show how the bug it fixes can be
  triggered, and the two examples it gives do not work.

--

vrf: unshare skb head before pushing Ethernet header in vrf_finish_direct()

This patch changes the check in vrf_finish_direct() from skb_headroom()
to skb_cow_head(skb, ETH_HLEN). The skb head is then private and has
enough headroom before the synthetic Ethernet header is pushed for
dev_queue_xmit_nit(). The patch is tagged Fixes: and Cc: stable.

> Currently, vrf_finish_direct() checks only skb_headroom(skb) >= ETH_HLEN
> before calling skb_push(skb, ETH_HLEN) and writing the 14-byte Ethernet
> header in place. If the skb was cloned prior to vrf_finish_direct() (for
> example by a netfilter or BPF egress hook), writing into the headroom
> corrupts the shared linear buffer of sibling clones, and valid packets
> with less than ETH_HLEN headroom are silently omitted from VRF packet
> captures.

[Severity: Medium]
Can either of these examples deliver a header-cloned skb to
vrf_finish_direct()?

vrf_finish_direct() is only reached through l3mdev_ip_out() or
l3mdev_ip6_out(). Those are called from __ip_local_out(), ip6_xmit(),
__ip6_local_out() and rawv6_send_hdrinc():

__ip_local_out()
    l3mdev_ip_out()
        vrf_ip_out()
            vrf_ip_out_direct()
                vrf_output_direct()
                    vrf_finish_direct()

The cgroup BPF egress hook runs later, in ip_finish_output():

net/ipv4/ip_output.c:ip_finish_output() {
    ...
	ret = BPF_CGROUP_RUN_PROG_INET_EGRESS(sk, skb);
    ...
}

So it can't clone the skb before vrf_finish_direct() runs. tc/tcx egress
on the VRF device only runs from __dev_queue_xmit(), and the direct path
never calls that for the VRF device.

On the netfilter side, the targets that duplicate packets (TEE and nft
dup) go through nf_dup_ipv4() and nf_dup_ipv6(). Both of them do:

	skb = pskb_copy(skb, GFP_ATOMIC);

The copy gets its own linear head, and the original is not marked as
header-cloned.

__skb_header_release() marks TCP transmit clones as nohdr. That means
skb_header_cloned() returns false for them and skb_cow_head() does
nothing.

The second claim is about packets with less than ETH_HLEN of headroom.
Locally generated packets reserve at least LL_RESERVED_SPACE(dev), which
is at least HH_DATA_MOD (16) bytes. Tunnels call skb_cow_head() with
needed_headroom before they push outer headers.

Which path gives vrf_finish_direct() an skb with less than ETH_HLEN of
headroom?

The code change looks harmless. It matches the existing skb_cow_head()
call in vrf_prepare_mac_header(). However, the patch carries Fixes: and
Cc: stable, and says the bug was "verified in QEMU on mainline v7.4-rc6".

Could the commit message name the path that was actually reproduced, or
describe the change as defensive hardening instead?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212083208.1279467-1-pointerliu%40126.com
