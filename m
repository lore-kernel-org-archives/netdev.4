Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259766;
	b=3QztBk6JzOlbzUITMWz38GBnYbemEL7gyb8eroVOcdxv3+2Xcg+n16UJyDxRBLzijnVI
	 SQF8ZPZTMseGk4EDI/RKnRmMihu1n3ExDl0rRS6FACouPdDrB8yGZ8R+LyoOEL0V/LW2I
	 IRdMPcOeFKd61tKykViXyAL2mDmf2tSpWAwVRMouKc8wy6nyWYSrzsWcgeQ3t/skYPP1Y
	 Go7Mox07EgNrJwIysQ5QUrnpUhoTxYys/9ik3pA/4xntaWPbIgWBI23rEQE8JnTJoQTYw
	 +KzstA9FiM6tOp9fE8wbmXAvPbEysR6SJ4Ks+vRaa3eU2DXVO0lzAXOXFUc5N7bQcIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
	b=VeNPAeBvru1du2Wib7LS5Dh9r4WAddD+/uwwwfTjQXqL/8IWSqpTXBVHTPNVL4CzPBuE
	 RE/wWlgWpEcu35aFHHIEuxJZ2eSemZTvlzp27Fv8LHIRTd2mA2F6caC/tZe14myMH+k2j
	 Yp4BIsiJXbn9BD3NT9hB3VJaUvgTfn2RMP2/DJDXbzBQcD/s86do+xQ+PqhI0246oZggb
	 +YBNS+9re7LQrO4WCEtoCizwpGleNBqrQLTguhQzUPx0QpbWEttoRIxFaGyTDSE/Wpkul
	 NUeQCoD8VZalAEksJ6eZG78Lq1BZWFsv7ajuZK5X7Z8aWgH8898qTshxyIuXK0N2JoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZ9jtnL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45EE606AA31
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 14:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45EE606AA31
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZ9jtnL8
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1551173a91.2
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 06:49:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259765; cv=none;
        d=google.com; s=arc-20260327;
        b=ToJT8juuX6O6nFHmtjfWGEuICEckRt+FdNhHdV2kgYX5gjlJQqfrUL06hv5md91T9H
         enNFkCEw2BZ8YwMj4HL1IOd+gm7bNXb4nfE2xdanGP7B/Zf2mNJvqO1Hn5QzYYTUTB82
         P9o4si448Zsmkg3PlWTZsHmuyA81eZPp2rlIMcBEv/qurIb1bD8sjXByEx5WY62cXufz
         KXUfrmu3NZJ+JxEjm9pXHv/FX6V/dMnQgs4h0F1DFjCsBTVfrkB93Korm8DBhKCwDJT5
         ukpyQtrMXN7A2ZtP2r1eN31fWl3YH7Uaaq3J0sV/G36e7szR+tlPtH9xPxteKq6SMyg5
         zZNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        fh=LdEcWzYvDe+Rz1aeWv2qMtJOmWsMC6RR9zoAShTYiLw=;
        b=szQtSVJ6rUG2wyJuBEZQ/ih+jI+HhWEA53V6uZHyHweGclgp3k0MtKI2oif09SK/vr
         yAXsrVzMB24DX9oBIqc2F3otUGhskXF2WrjoCsOR9ux67i8hQopJxP/cduGY3JlnDHlY
         BF0pB3HDgyT/6ZpF8xNkSWdw7ctYy+ocZvZ+UYZu/ElbLgSJIcpSoQGv62Xn4XkpXfuT
         llijKm5YwXFGqBLJPM2KiknTtsMSIGRWZ4OYy8akwtgK7foYPcReicn2Z0dl7mBXIzJ7
         Oj+YgS5yBfkOR4LCzzWrNUup2KwDsbegiK8k89UNuavdQ1EKd6VOnR/DolzvPhkqp1TM
         L99A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797259765; x=1797864565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        b=QZ9jtnL8xuE7VBFWrypUi55GbSShjb2oUhnez/VUy1QhbN3OWgD/yQ5HvqPqPYnIYD
         1ZX1NvtTvDobbdRElVs61hgUigX4tIFdKAOPkleUBP1vCpkcSFhevGP4TXhMr7gWJXGl
         aNGXPKqmGlpsSg80/JxEt4cvDY3iTAN93VfoRDn4Tn22QPATAe0qEDBl4mbHDbGBz3pJ
         c02GZfbTI/p0IiPFkEBMzrm+Hp0Rb64YDcTm0SlBMP9ugdNArq/dZ9hew84trAtSV3cR
         xbYo/sz4owi0PgBQ6F9HBDNUvlfYoK+8FS4y19Y8xbnKHg25rjnmtsIzm9AGSZrJaEVP
         gr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259765; x=1797864565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHb/6u+VWkfmRciA03BBI3syFF79AkbogOXtkAltnHg=;
        b=w+Ueidf16BiKAtHFCAcbLTXgV6fK49/4CQotBvA8y4xRn/qtENzLkIt+xIMac9h5HG
         Be/Wav+bzWUOH9DLsrieBz0yiLwyXjc2Wj7HSYxI5f5qznOP6Znsm5Xnzy5tuIsh9JO1
         wea7opqTjqT1X6Rvm0Z2VCmW5M1C6wOpg4VpcG7XksiR0e39g383nlP1keQ7uOIWnkNx
         DiJxNVAx3UUw5U49rYJUs1PRwxxV1gJRuKDVQ1WSWNKd82q6FgkfIxu9OVqLP5nqeK3P
         YmkH08obG2W4HKb7Gz6j36wvSkZTC2MW9VsY0cJ94hV7rWeB55DJgLwF/KMTglYRJp4W
         AK/A==
X-Forwarded-Encrypted: i=1; AL+hErHRZ6hyQ9xwIKGGvrVGhs2rC4AKrZM6KKpgrlgklhpkd/B0QuDcE6EYEQWH6nBZ84T0mTYQIUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqLRHP0qKGWZRAs9rOyw6rIIInfcnAdyFS/Nhg6pWjX4O4ISXt
	iRZpJjBEr7aqfxMKXZLG68chMhc15tlh8hDJ5FXButnnkSJPQY3/N0AUXdX0jRKV+04/5MVWmci
	PLD1exrJ0mOxNYOkgvGRfj26CEKIty/c=
X-Gm-Gg: AZFdTZfd4Bs/PdjBKq7Q7jeAK0GeJpBGtLd6BzvVE6kyJaaHdtf65uvObow3FlCyGzg
	lODjCVo3kZg7OXs2ePULp7VtvQl4GkWZJyvFx1op71UhpZr+dHLHku4T3Pj8lrXzY77hUmCooh9
	cwikabNyvSBR0xkWApOZl56bvon9ZtyPMNypf+RaktvK2ZAggwG2E2iR7UWqy0k7FTaEhUjyo5P
	zi5rTEJ0EB27aUapAlSgcdi50zk/XoVVLjq8lwbrwpayJ+4yHXtr2mZ/WTWV9v1mfgEh8XA345J
	FbROet7KQP3p/dKYAMFJ7rO7rOh6en4+zIOCWvl2bBVDwjR00dGI8TXHZmfjO5waqdN27heX8hq
	GKx830LzZoQtEJN6L+/2zStmcltaQ2JanqIUVfee3Dp/WnMg5JKRUQ/OeglSC
X-Received: by 2002:a17:90b:5590:b0:3b4:ab19:ae01 with SMTP id
 98e67ed59e1d1-3b8e0648d9dmr5289057a91.21.1797259765059; Mon, 14 Dec 2026
 06:49:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210075229.2611142-1-bjorn@kernel.org>
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Mon, 14 Dec 2026 15:49:11 +0100
X-Gm-Features: Aa3M54pOxYJ5Pxj5wVjhyTzRxbmIlow2iWsmJR50rJNRRTXtUhQ00YjMBNE6yUw
Message-ID: <CAJ8uoz2si5xpEmPhprhQwmTzCQATWGo=riHRyycduxQua7xtcw@mail.gmail.com>
Subject: Re: [PATCH net v7 0/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, 
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	intel-wired-lan@lists.osuosl.org, =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, 
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>, 
	Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>, 
	Jason Xing <kerneljasonxing@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 at 08:56, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wrot=
e:
>
> A packet that AF_XDP receives in zero-copy mode over several buffers
> keeps its shared info, the fragment list and its count, in the UMEM,
> which userspace can write while the kernel uses it. A rewritten list
> or count makes the kernel read and write out of bounds.
>
> Patch 4 moves the shared info into the buffer pool. Patch 1 makes
> libeth count XSk XDP_TX buffers one by one, as it read the shared info
> at a later bulk flush. Patches 2 and 3 fix skb builders that relied on
> a tailroom that single-buffer pools do not reserve. The generic one
> sized the skb head from the frame size, and i40e, igb, igc and ixgbe
> read past the data.
>
> Sashiko found the issues [1], Cl=C3=A9ment the one of patch 2 earlier [2]=
.
> Patch 3 was reproduced on igb in QEMU.
>
> v7 was tested on igb and veth in QEMU with KASAN and kmemleak. The
> AF_XDP selftests give the same results as on net/main, and the patch 3
> reproducer faults without that patch and passes with it. v2 was also
> tested on virtio-net and on mlx5 hardware. None covers multi-buffer
> zero copy, XDP_TX on idpf or the generic skb builder, so i40e, ice,
> idpf and gve are only build-tested, patch 1 included. Intel folks,
> could you run your multi-buffer zero-copy and XDP_TX tests on them?
>
> Also found and not touched here: libeth may send only the first
> buffers of a multi-buffer XDP_TX or .ndo_xdp_xmit frame when the XDPSQ
> fills up, and drops the rest. The head stays on the ring without its
> last descriptor. Patch 1 fixes the count of such a frame for XSk
> XDP_TX, but for the other two the head still counts the whole frame.
>
> libeth can also leave the frags flag on the head of an XSk XDP_TX frame
> when a bulk flush fails partway, and free that head later with
> whatever fragment list the pool holds by then. That predates this
> series, and the libeth folks will fix it separately.

Thanks for this fix Bj=C3=B6rn!

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> Changes in v7:
> - Patch 4: do not reset the fragment count on free. With the shared
>   info in the pool, a late free of a libeth XDP_TX head would write
>   the count of the packet the pool builds next. The first fragment of
>   a packet sets it (Sashiko)
> - Add Jason's reviews, rebase on net
>
> Changes in v6:
> - Patch 4: keep the tailroom of multi-buffer pools and the UMEM
>   headroom limit, and say that a backport needs only patch 1. Handing
>   the whole chunk to the device moves to net-next (Dragos)
> - Patches 2 and 3: drop the sentence about the last patch
> - Patch 3: give a reproducer without tail growth, as v6 no longer
>   lets the tail grow to the end of a chunk
> - Add Dragos's acks, rebase on net
>
> Changes in v5:
> - Same code as v3, with the messages and tags of v4
> - Drop v4 patch 1, which made libeth count completed XDP_TX buffers
>   up. With an exact count, a partly sent non-XSk XDP_TX frame can
>   bring the in-flight count of idpf to 0 too early, and idpf then
>   completes XDP_TX buffers as XSk xmit frames. An idpf XDPSQ shared
>   with XSk xmit needs a wider idpf and libeth fix (Sashiko)
> - Patch 1: keep the old sign, as acked on v3
> - Rebase on net
>
> Changes in v4:
> - New patch 1: count completed XDP_TX buffers up in libeth. v2 left
>   it for a separate fix, but patch 2 depends on it (Sashiko)
> - Patch 2: count up after patch 1, and describe a frame cut short by
>   a full XDPSQ (Sashiko)
> - Patch 3: give the worst case, the whole shared info (Sashiko)
> - Patch 5: state what a forged shared info allows, and the privilege
>   it needs (Sashiko)
> - Add Maciej's reviews, rebase on net
>
> Changes in v3:
> - Patch 2: describe the 2K chunk case and its impact (Sashiko)
> - Patch 4: give the shared info of the pool its own cache lines after
>   the data path members (Maciej)
> - Patch 4: say that backports need patches 1 to 3 (Sashiko)
> - Add Olek's acks, rebase on net
>
> Changes in v2:
> - New patches 2 and 3 (Sashiko, Cl=C3=A9ment)
> - Patches 1 and 4: kernel-doc, buffer flag and ordering fixes
>   (Sashiko)
> - Drop the selftest patch, it goes to net-next (Maciej)
>
> v6: https://lore.kernel.org/netdev/20261209065904.1420738-1-bjorn@kernel.=
org/
> v5: https://lore.kernel.org/netdev/20261207103558.3530745-1-bjorn@kernel.=
org/
> v4: https://lore.kernel.org/netdev/20261204142030.626820-1-bjorn@kernel.o=
rg/
> v3: https://lore.kernel.org/netdev/20261203095647.3448925-1-bjorn@kernel.=
org/
> v2: https://lore.kernel.org/netdev/20261130123737.125432-1-bjorn@kernel.o=
rg/
> v1: https://lore.kernel.org/netdev/20261127142131.3527737-1-bjorn@kernel.=
org/
>
> [1] https://lore.kernel.org/netdev/179561567996.3135.9952128421877275714@=
kernel.org/
> [2] https://lore.kernel.org/bpf/20260629072300.1664622-1-clecigne@google.=
com/
>
> Bj=C3=B6rn T=C3=B6pel (4):
>   libeth: xsk: Count each XDP_TX buffer on its own
>   xdp: Size zero-copy skbs from the data, not the frame size
>   intel: Copy the exact length of XSk packets to skbs
>   xsk: Keep the shared info of zero-copy buffers in kernel memory
>
>  drivers/net/ethernet/intel/i40e/i40e_xsk.c   |  3 +-
>  drivers/net/ethernet/intel/igb/igb_xsk.c     |  3 +-
>  drivers/net/ethernet/intel/igc/igc_main.c    |  3 +-
>  drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c |  3 +-
>  include/net/libeth/tx.h                      |  8 ++--
>  include/net/libeth/xdp.h                     |  9 ++++-
>  include/net/libeth/xsk.h                     |  6 ++-
>  include/net/xdp.h                            | 13 +++++++
>  include/net/xdp_sock_drv.h                   |  8 ++--
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 31 deletions(-)
>
>
> base-commit: f19082084d60cac532a1be84a9a1d95fadc5416f
> --
> 2.56.1
>
>
