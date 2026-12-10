Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919657;
	b=CKoqhyC/28G45JGVC3l0SxZyWT5pK51wW78diDvGXt4wOyKGIOC7G2Qd94uE5R/dLMFE
	 x+fIkbQkTXCdXGIc3y0BTX7UsYtcZb5mP8lPd+CP2sMOQCzgrBNAsCHYvlF6sBIEWWhUX
	 vsXLrdzgeZCxwe4SF41Vp7inSEA1SNxn2Lggy1oB9hPEhFt5lGsyiBJJzeLBCee1YVYPa
	 +EImB9N4p0QeGVgbnANPRqpSMVeAwldyor6JAPXyD0EEPhFaK2nRckD01DFuesZtx4ZAM
	 SaNR9JVmTprQ63g/GC6XZOBWB6WErr0froYaSQqmhOaQ8r0fqnsQYHMlzHAPdMl9b/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=k2Ihz+PmDhFT912AeTUYf4Oy8E6o1n5Ee/QdbvLCAdY=;
	b=FRHtAHhuUGNnX6NJzxLt+JrV7Rpm5kFeecRBVW07t8uNU0lZ3Y3aOS5jdKYkSFqIu7Dl
	 Bnhr+Eoj2rT2rPQ0ZCSXPOW1UNfMhPB60pomCLW1G0XNIT/aX3QLgMtGkgt/mPeyuvyy+
	 AufCttbYosL6Yz8bzM0vvc+fqxMUXGXtsxWFe+nTJ/bgerTJo0bHco+t1X3rodb3HZ9sW
	 BHMiB4pcNt4/Yzi+lHoRBjVz1mj5y+7Zs+EPunL3+BQIpbBGFgIq6jzE18o2cobTLMYKj
	 el+GAvd0Iknw54CPot5kMkLr5bwnUYJIoNMuzKLIRKEW/SiZl3t6uP7MyyQX9mFThMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JHRuJL/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15FC606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 16:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHRuJL/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 210791F0092B;
	Thu, 10 Dec 2026 16:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919657;
	bh=k2Ihz+PmDhFT912AeTUYf4Oy8E6o1n5Ee/QdbvLCAdY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=JHRuJL/5Qjto1NA0v43lLOjnih/Y96ZGCzgrMrKjTjl+zHTs+7fLDA7eX+EraCMIS
	 0oCzzAXi1J/7V0Dx79f2wOdVyDPP6Aj7cJO5PFu4BTNxJ3WWF0LVSUFRSqvIsQw/Tl
	 Pj8dij0CS5j999ezI486X7Owqtm2AsWQi9nanLI0hGWbjys+tFPorpGyOOvhAndhVr
	 mOG57wkYHr+cVOmsMqDMChdmbda+5qMawwA0kYaN5AYgE8qsobAWHDPYFhkR2dcMg1
	 6joxq6VkLvVHeJnoTdIsZd5JNjX0PSrOzl+Ry8BCVP7NPt4UnFRMKued3d/z1kycLb
	 Rpr+mgcoikpug==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 magnus.karlsson@intel.com, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
In-Reply-To: <20261208120959.1194255-3-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
Date: Thu, 10 Dec 2026 17:20:53 +0100
Message-ID: <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Magnus Karlsson <magnus.karlsson@intel.com> writes:

> Let zero-copy drivers offer the UDP Segmentation Offload (USO) that the
> previous patch added for copy mode. Drivers advertise support with
> tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
> user space as the new tx-uso-zc netdev XSK feature. A pool bound in
> zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
> without tmo_supports_uso keep handling a USO request as invalid
> metadata, so xsk_tx_metadata_request() ignores the packet's metadata, as
> before.
>
> The core exports xsk_tx_uso_validate() from the previous patch and three
> new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metadata of
> a packet, copies its header into kernel-owned memory supplied by the
> driver and validates it with the validator from the previous patch, so
> that user space cannot change the header after it has been validated. As
> in copy mode, requests that produce more than one datagram also need
> NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
> gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request is
> dropped. Launch time is not supported
> in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
> header for hardware segmentation, by clearing the IP length and checksum
> fields and removing the aggregate length from the UDP checksum seed.
> xsk_tx_invalid_descs() lets a driver count dropped requests in
> tx_invalid_descs. With a shared UMEM the owning socket is unknown, so
> they are then only counted when a single socket transmits on the pool.

Sorry for the slow turnaround, Magnus! This patch had me thinking about
userland discoverability/feature support, and default behavior. More
later...

[...]

> diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documentation=
/networking/xsk-tx-metadata.rst
> index 5a002ddbb1af..984618fe8b42 100644
> --- a/Documentation/networking/xsk-tx-metadata.rst
> +++ b/Documentation/networking/xsk-tx-metadata.rst

> @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
>  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
>  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
>  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH_TIME``
> +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-copy mode
> +
> +``tx-uso-zc`` reports driver capability. In both modes, segmentation is
> +also switched by the device's ``tx-udp-segmentation`` feature, subject to
> +the limits described in the UDP Segmentation section. A driver may also =
be
> +unable to offer USO in some configurations and then ignores USO requests,
> +as drivers without ``tx-uso-zc`` do.

With timestamps we can lose the timestamp but still send a valid packet.
With launch time, it can go out at the wrong time. And with checksums,
we can send a packet with a bad checksum if the driver doesn't do the
offload. So our TX metadata already has some loose semantics.

For the sake of discussion: I wonder if we really want another footgun?
With USO, ignoring the request changes the packet layout itself. I mean,
we can end up with unsegmented packet w/o checksum?

Could the feature bit reflect the actual configuration instead? Or would
that need a per-queue configuration, which maybe hints for a need of a
query/validate interface on the socket layer?

Also, could we drop and count requests that can't be fulfilled? For me,
if a user requests an offload, and gets something else. That's...
run-time debugging no one wants. I'd rather have a fail, and the app can
do the splitting itself if bind fails.

Now we have something like:

Failure reason                                               Behavior
---------------------------------------------------------------------------=
--------------
Too few XDP TX rings                                         USO request si=
lently ignored
TX ring configured too small for USO                         USO request si=
lently ignored
USO header storage unavailable                               USO request si=
lently ignored

USO disabled through ethtool, and segmentation               Packet dropped
  is required=20=20=20
Invalid USO headers or metadata                              Packet dropped
Hardware segmentation limits exceeded                        Packet dropped

Maybe we should think about error in completion, or a more elaborate
error stat?

As a start I think we should be strict when a user expect offloads,
rather than best effort.

[...]

> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 31658ab9d024..0dd32b3ca22e 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -560,6 +560,37 @@ void xsk_tx_release(struct xsk_buff_pool *pool)
>  }
>  EXPORT_SYMBOL(xsk_tx_release);
>=20=20
> +/**
> + * xsk_tx_invalid_descs - account Tx descriptors rejected by the driver
> + * @pool: buffer pool the descriptors were consumed from
> + * @nb_descs: number of rejected descriptors
> + *
> + * Report descriptors that were consumed from the Tx ring but rejected b=
y the
> + * driver in the tx_invalid_descs statistic. The driver must still compl=
ete
> + * them. With a shared umem the owning socket is unknown, so the descrip=
tors
> + * are only accounted when a single socket transmits on @pool. The socke=
t is
> + * looked up when the drop is reported, so if a socket is closed or boun=
d on
> + * @pool after the descriptors were peeked, they can be accounted to ano=
ther
> + * socket or not at all.

Hmm, so the core knows which TX ring each descriptor came from, but the
batch passed to the driver doesn't keep that information. If A and B
share a pool and the driver rejects A's request, the helper counts
nothing while both are bound. If A has been removed by then, it can
charge B instead.

...now maybe this is more of an extension but, would it help counting
driver rejections against the pool rather than guessing the socket? A
descriptor can be valid even if the driver can't perform the requested
offload. Keep that count separate from tx_invalid_descs? It tells the
app that the pool had a drop, not which request failed. The completion
still just returns the buffer.


I think my TL;DR is -- I would like a stricter mode. If I want to use
USO, I need to to behave correctly always. I also need reliable knobs to
know what didn't go out, and why.


Bj=C3=B6rn
