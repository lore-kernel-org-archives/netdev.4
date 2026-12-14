Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259195;
	b=Jag6YCs3DfbDi0lrQuOSp0x3slSFc5bYQiKcEpSR8dkCPqO8fZuFyhbXkMA3Tk7N8eJ7
	 Ur6GS9LH0IS0wCJiZugiDanpb3WwmRJXjr5Ncdnt1sPk3J6NbDrqFxmjHpJhQ2uGCTKw2
	 +iWN0C9na2onEa0kEkw404QoqbQsnqoDt/lCQaxkstD2d5WpqAr/Kk3mX39m4myPCs4Wt
	 dFNcOhDGxvoq/oCtvd+ne4EOvuNtGKtoRjpsGjaNsWQT15gyaIKSvQ0hIf/+5IZGjcDqb
	 89osdsthYLeWcJ43uiv63eQ5+iS+jkX0q8W354ufGm+rVXZRxx/vY2de+L3R5D2LjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vzeXMx6K8itA2hnA78Btnf20QaUxJv8TrgsGmnVsLPA=;
	b=Ify051xyOdBBOaOthrjF2cS58JMk/CTpsafpu/ZVopIYQu/jdXPHwgR4KnKmGMumZcnx
	 nOAFodxfvl+onSbnGJjX3Z3GXzL6Sdimw+MNjYv3HRaqVTLA6Eyrn6V0TkeuGvR/5kJY4
	 lCTLHUrTb4Mvn57IZmn/XKXJxYMC6nw7jIJbVLK/ZGa4twraoBP4anbakGaX8hkcwpEZU
	 JV41liRcHrDumIAdiDKX65fN7p+z3zgLpzd886X0c1mn4yuPuxBR8jdR8gbcPfRPteNoX
	 r4xN5p+Xw5aEigjoBbOwB/BJXcXpBFpa83zwiM3TQwAjvkzd+ybtkCRa3G4MFWQljqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKAsBtal;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E286E606A334
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKAsBtal
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056401F01564;
	Mon, 14 Dec 2026 14:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259194;
	bh=vzeXMx6K8itA2hnA78Btnf20QaUxJv8TrgsGmnVsLPA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CKAsBtal8Z92n3BW8WNhHRfT4ar1id290rOOgwMaE8jCmP4TizXrcQQMr+/jYRmQn
	 yYTvbtMlfB8Y6cMX2M3BNZuE6Wjbo+QNghgPlqKSpbW91ipMt4XxPGWdHxZCFHBFBc
	 frzZgrFzuhk1Ta/9c5bHoty02tKHLE3NS6MjzS8xmBoRSzxI8V2vb7cnBBJtcYszp1
	 Qp9sztjPuzNpAdl74dbgRV0QxrMIIaHqFtr0nrfcg+LZbUCHr2/7pHwJJCmz/b4UBt
	 Cs8N6Vc2EfKYrDejmldd+sx/fyWAMX0qrDkryUs7OFE46QKy2QvdlyW39kgFFIn4bn
	 Wo/OLINSAYU9Q==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@gmail.com>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Subject: Re: [PATCH net-next v2 02/11] xsk: add USO support for zero-copy
 drivers
In-Reply-To: <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
 <20261208120959.1194255-3-magnus.karlsson@intel.com>
 <87qzfpumxm.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz2PqPUSH5AACY9rjV8ALwhaLYe9qNbdPwcsF=OeRoBxEQ@mail.gmail.com>
 <878q1wt734.fsf@all.your.base.are.belong.to.us>
 <CAJ8uoz1-5g_32162dADFYSJyYyPfJXXXmjFRErMdSPT+Hvi8gg@mail.gmail.com>
Date: Mon, 14 Dec 2026 15:39:51 +0100
Message-ID: <87o6aorknc.fsf@all.your.base.are.belong.to.us>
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

Magnus Karlsson <magnus.karlsson@gmail.com> writes:

> On Fri, 11 Dec 2026 at 12:00, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wr=
ote:
>>
>> Magnus Karlsson <magnus.karlsson@gmail.com> writes:
>>
>> > On Thu, 10 Dec 2026 at 17:20, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>=
 wrote:
>> >>
>> >> Magnus Karlsson <magnus.karlsson@intel.com> writes:
>> >>
>> >> > Let zero-copy drivers offer the UDP Segmentation Offload (USO) that=
 the
>> >> > previous patch added for copy mode. Drivers advertise support with
>> >> > tmo_supports_uso in their xsk_tx_metadata_ops, which is reported to
>> >> > user space as the new tx-uso-zc netdev XSK feature. A pool bound in
>> >> > zero-copy mode keeps tx_uso_supported only on such drivers. Drivers
>> >> > without tmo_supports_uso keep handling a USO request as invalid
>> >> > metadata, so xsk_tx_metadata_request() ignores the packet's metadat=
a, as
>> >> > before.
>> >> >
>> >> > The core exports xsk_tx_uso_validate() from the previous patch and =
three
>> >> > new helpers for drivers. xsk_tx_uso_parse() snapshots the Tx metada=
ta of
>> >> > a packet, copies its header into kernel-owned memory supplied by the
>> >> > driver and validates it with the validator from the previous patch,=
 so
>> >> > that user space cannot change the header after it has been validate=
d. As
>> >> > in copy mode, requests that produce more than one datagram also need
>> >> > NETIF_F_GSO_UDP_L4 on the device and must be within its GSO limits,
>> >> > gso_max_segs and gso_max_size or gso_ipv4_max_size, or the request =
is
>> >> > dropped. Launch time is not supported
>> >> > in zero-copy mode. xsk_tx_uso_prepare_headers() prepares the copied
>> >> > header for hardware segmentation, by clearing the IP length and che=
cksum
>> >> > fields and removing the aggregate length from the UDP checksum seed.
>> >> > xsk_tx_invalid_descs() lets a driver count dropped requests in
>> >> > tx_invalid_descs. With a shared UMEM the owning socket is unknown, =
so
>> >> > they are then only counted when a single socket transmits on the po=
ol.
>> >>
>> >> Sorry for the slow turnaround, Magnus! This patch had me thinking abo=
ut
>> >> userland discoverability/feature support, and default behavior. More
>> >> later...
>> >
>> > No worries and thanks for the review.
>> >
>> >> [...]
>> >>
>> >> > diff --git a/Documentation/networking/xsk-tx-metadata.rst b/Documen=
tation/networking/xsk-tx-metadata.rst
>> >> > index 5a002ddbb1af..984618fe8b42 100644
>> >> > --- a/Documentation/networking/xsk-tx-metadata.rst
>> >> > +++ b/Documentation/networking/xsk-tx-metadata.rst
>> >>
>> >> > @@ -237,6 +259,13 @@ Query the ``xsk-features`` attribute in
>> >> >  - ``tx-timestamp``: device supports ``XDP_TXMD_FLAGS_TIMESTAMP``
>> >> >  - ``tx-checksum``: device supports ``XDP_TXMD_FLAGS_CHECKSUM``
>> >> >  - ``tx-launch-time-fifo``: device supports ``XDP_TXMD_FLAGS_LAUNCH=
_TIME``
>> >> > +- ``tx-uso-zc``: driver supports ``XDP_TXMD_FLAGS_USO`` in zero-co=
py mode
>> >> > +
>> >> > +``tx-uso-zc`` reports driver capability. In both modes, segmentati=
on is
>> >> > +also switched by the device's ``tx-udp-segmentation`` feature, sub=
ject to
>> >> > +the limits described in the UDP Segmentation section. A driver may=
 also be
>> >> > +unable to offer USO in some configurations and then ignores USO re=
quests,
>> >> > +as drivers without ``tx-uso-zc`` do.
>> >>
>> >> With timestamps we can lose the timestamp but still send a valid pack=
et.
>> >> With launch time, it can go out at the wrong time. And with checksums,
>> >> we can send a packet with a bad checksum if the driver doesn't do the
>> >> offload. So our TX metadata already has some loose semantics.
>> >>
>> >> For the sake of discussion: I wonder if we really want another footgu=
n?
>> >> With USO, ignoring the request changes the packet layout itself. I me=
an,
>> >> we can end up with unsegmented packet w/o checksum?
>> >
>> > Yes, and you are right we do not want this. We want the same semantics
>> > as in copy-mode: a request is either segmented by the device or
>> > dropped and counted. So strict semantics it is.
>> >
>> >> Could the feature bit reflect the actual configuration instead? Or wo=
uld
>> >> that need a per-queue configuration, which maybe hints for a need of a
>> >> query/validate interface on the socket layer?
>> >
>> > I do not think a feature bit would be reliable as conditions can
>> > change after binding. A per-queue bit could be stale by the time an
>> > application reads it due to device changes.
>>
>> Right... maybe just keep it for discovery, and let bind check whether
>> the queue can actually do what the app needs.
>>
>> >> Also, could we drop and count requests that can't be fulfilled? For m=
e,
>> >> if a user requests an offload, and gets something else. That's...
>> >> run-time debugging no one wants. I'd rather have a fail, and the app =
can
>> >> do the splitting itself if bind fails.
>> >
>> > Agreed. How about something like this for a v3:
>> >
>> > * USO becomes opt-in with a new bind flag, e.g., XDP_USE_USO or just
>> > XDP_USO. Reserving Tx metadata space no longer implies USO, which
>> > should answer your question for patch 4.
>> >
>> > * A zero copy bind fails if the driver cannot offer USO on that queue.
>> > The application then finds this out by bind time and can segment the
>> > packet itself.
>> >
>> > * After bind, a USO request that cannot be segmented is dropped and
>> > counted, never sent as is.
>> >
>> > With this, I think your table below should have no "silently ignored"
>> > rows left and zero-copy behaves like copy mode.
>>
>> Instead of XDP_USE_USO, maybe have one pre-bind socket option with a
>> mask of required TX offloads? USO can be the only bit we support for
>> now. Then, reserving metadata space wouldn't opt in. The mask says what
>> the bind must support; the TX metadata still says what to do for each
>> packet.
>
> Sounds better. How about reusing the XDP_TXMD_* flags for this
> setsockopt? Only USO will have an effect at the moment, but others
> might want to have this "strict" feature in the future.

Exactly -- that was what I was thinking.

>> If the queue can't provide USO, fail the bind so the app can split the
>> packets itself. If support goes away after bind, drop the request and
>> return its buffers. Don't send it unsplit...
>>
>> Makes sense?
>
> Another question is the tx_offload_dropped counter. Should it count
> dropped descriptors or packets? The first is always well defined even
> when packets are messed up and the other counters on the Tx side are
> also per descriptor. Counting packets though makes more sense from an
> application point of view. Both units are already used for counters,
> for example rx_invalid_descs (descriptors) and rx_dropped (packets).
> What do you think?

Hmm... I'd count failed offload requests, i.e. packets before
segmentation. If I change my UMEM chunk size, I'd rather not see a
different number of offload failures for the same workload.

For messed up descriptor chains we already have tx_invalid_descs. Once
we've identified an offload request and can't fulfill it, I'd bump
tx_offload_dropped by one. Wdyt?

Still think pool-level accounting makes sense here!


Bj=C3=B6rn
