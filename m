Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796820527;
	b=Rt9BA98li+MGb4Zgv+LEXZ7lXZBw5Hsrc57tawny/iG79Rvq1YF0Qg37fIJKgG5OzdLj
	 qWiTsv3BOT0X+3afqXPPFEa1KNOhUgPkHi+URMAiMnj+3xYSSjwK/tXyzfG5fNfkuuBHO
	 82tOqG8MoKioFdvCaL+srsrxJk3eCx1hewx22wu8b5TYwcOyuoB4J5PZmA/bphnLaMphS
	 98snDBwwzgXzWtLTxEP9zmtwqJwDDwCujnh57x7NtmQqyprU+7rIWfrFg0Kx8fRn2wLgK
	 Q70RPgtvhLkQz6QWkiHoVRpfsozygEnY4HHQjOpO62zADTdTbtAeiM+J3Pyl1JofItQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
	b=h5rgQvDlutmuiFQhv2AdwGl27y1F0YwPG9MxqcQ/7/uDu+56OxD1HnP/M+yAG9SQmS7s
	 OD3Y0C28GvYsmXiCSXuIh5s5NEFInq8rs3MkNC325iShabsZkI0+++kbIfB5EJ2PmNlIt
	 bwV/8a4CWlWvKjGtP7BjTny86xgTIZIiYTOWAJAYPNxRbVV0Xdi/Kj1qX5H1Vd0Uo+G6O
	 5zdnfE0XlLVHYFMo+IJqp/ZQlrGxMcdeVkAcQgxTRjrcn8VsK8mo5M49878Jztzm1pear
	 1gRh9uvMeGGx+zqmFaMH2ooPDOksRz3YK3oSIa+yzo2YGBewlPZyBOF1rJlDhT+JV8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP8wa8Nf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BB5606A32D
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 12:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cP8wa8Nf
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso596052e87.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 04:48:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796820525; cv=none;
        d=google.com; s=arc-20260327;
        b=qL+VHRPJHRejhEDvvtrbYYrYaj2L4rW3nL7My8yed9TZTb9pht35qIFTQUhI/KojXd
         QMexp+z4pMAoQs33dQzh48yTRt3mg1q80VCZ0rcdB9qVGMfVTZo+n087QG+iC8piZ/+e
         +16jIYAtxfaqcIXQFdKjIBxNH6y8n7xryHEnn4wO2bRDie/dDc3QBAjjzC49d5GdSKR5
         JFklFxORZTrL2t2VIUrS9YP6DdsL3ytMOSsXoxsoeTaneRKP8Z1hrnhcn6fuYuKQPHvr
         /QOJQIq0q4WbSYykutmuo96VKztUBFJELwAwTex2M1MCCbvOhF08tsUpn1HsiUGP3dKq
         jepQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        fh=8TqK0cJ6fRlBptdReqkWyiHhzXX59g6np/xdC0eQlNo=;
        b=FYuC+OfPrQIWJvbUQwxUwVBspYqUS5EpLOmyP2bowHRYpiwvPm9oWVvNJHeoygIO/G
         XoKKA1Iyha2JpLUloPP41OIyN309DoVzFSEQ+GCAX9l8mE1xvz9uFkwqbm1NXHnsa5X8
         B68606NarTBve0lg7uv6L1+VUZJqwfLkKjS6U+QsfZ7RnyJut/J3phz8tVQAYtYHaof4
         IzGEe8tiAZJnr/curE6Aucuv5bSPoVR2BV+O5Z7MR5LdjYgiBavKY53p71QNs6foIs87
         BRDxksM+GP0ByRETpPMw9mI3oq/mxXRIkvEhSHWxYhA4dTUKGSQVVErcOZqhHC0jt+Wr
         D7qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820525; x=1797425325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        b=cP8wa8NfR6KVj208LpAI/B7Gs+2I70PA1EzrpQZoOxYXyW68UXVG1nkkKP+IkBrFFa
         /y38S2bAKB+VmunFanyKI+xfnKQgq2jo37p+Q8Xw/H8x7XqzHxG0tttR0Io8F3M6n0Kv
         N98uX6N6+3gknob89FN6XVBN/oa5Gyw5n8u71wzSeZOy2TEPF2hztjy6FZSdXLtv3M7h
         hzjdQN9YdPF+cxt02QFxM1zqxjRjBk30vyjErsWD05t8t1zC5h4BmG1y43D/7JFRXKDe
         1KAGb7hXr9j0a9GxooTEroaRRssiK9XYOa83VbGo1B6reaswjltrWrsi9iwm8TGeUOx3
         XAsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820525; x=1797425325;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpQg2lqGyDC9SGgaqSsY8Qb85bUODIHdK8Ho5wlDJ4E=;
        b=ZSFOM2aCLGXDqxe9RTH1kxFdg4nH1VK9yS5AMAQTs3TrBhvUY7rFe93FqFEu8kRW3a
         7c+7RiSpEErO5nDdO5FtGT/IC0ODy5iOwuvkWe275ZKmWzb4DdAF6VXFnt9JBpjOyqdt
         9+t1UXuTdwMdZXJyCGruFc3Fcy4Ab1Rohm+3weo7+nnQ7/a+bTBr9WEc1Jr/ezmSsbMl
         l1r1IyqP04/6GHgMCpZ2cm0Y2cF+FKzziEcYmxLTawKD/nmSPSHTuQITjbVt4yJYpMAx
         jbnamVzi9beEQd9zj4l1Fcn59j1JJnMViQarq1a/gk3QliQwq9cxPJ1x1ZTzDn2tcV2b
         LwRQ==
X-Forwarded-Encrypted: i=1; AL+hErF54a4haaFV2fed2pZjRupaZ3CwlcIwrZj74HfZuYEmt3cWs6TVryil7mZZOuwU2qOgz0ppwu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyJ82+TX9ANQ7VEBJ7VGD6uGK/glk7gH7nLA14hLBgI7AFH7C
	QT1IcUTlplPhY12B7BkK2nvA7K7hIF7CFOTijSATf4cGSlXWK/rn3vs/+bLa0sr5vMbQW3sYDf2
	VwDkk2nKHYZlg0EEG2AxKbC60N2JqtAnxeqoFwrw=
X-Gm-Gg: AZFdTZeOzdpUVa8z/1Xd8XykECFizUYJB+JX0Hi7z11oBrjenb3XKOouI6BigwBK01Y
	kI0J/zM5juzqQfDicMB+7adeK26pbIq4RJ6DjRNVzOcc1t1e0jCUeWNdmT0bAMndzLJYXs+fjnh
	mGb/gENxffLEDs+Gblr6I2ti8WIQp3UMfysrxXkViSXMQlDb2hUNZWk32adH5MhX2HEBCNbTQff
	M+egB/l0zFQ2T5kY9x3qCMmeGKekUDs7SDjDHlMWYmcNZ/D8/2tT6VBXk9+d+0llQWjirb7rR6a
	euyr+5ESAVM4Njf71lNaqj4Q6S2+ocynlltCpMIH3c0Xz6l1J7D+T+vzNwIhyg0cUNpQmov2i22
	9nAV85+VKsA8cWwm7hjtMB86mvWhesKhZ76RKBuAp79hslh5E0QVm5tkJ1aiVWKK+gFJGxmHzpa
	PC4+Y6PQj5n7cytCO2X27wYQif9taD0OXqlEKolPaFA1gtFKULCus=
X-Received: by 2002:ac2:5691:0:b0:5c3:9bfd:780e with SMTP id
 2adb3069b0e04-5c3b4b7d114mr684229e87.56.1796820524819; Wed, 09 Dec 2026
 04:48:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209065904.1420738-1-bjorn@kernel.org>
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Wed, 9 Dec 2026 20:48:06 +0800
X-Gm-Features: Aa3M54pkIY0BZv5lsavl-2IuickKJ5xO9_9lXFesTZvxEolUYIB4VFhTTKbQN5g
Message-ID: <CAL+tcoCBXwrgXrpm_ZWoxH8JAHuspcgmzs=bHq3KX+pRzATK1Q@mail.gmail.com>
Subject: Re: [PATCH net v6 0/4] xsk: Keep the shared info of zero-copy buffers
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
	Michal Kubiak <michal.kubiak@intel.com>, Dragos Tatulea <dtatulea@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 2:59=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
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
> v6 was tested on igb and veth in QEMU with KASAN and kmemleak. The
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
>  include/net/xdp_sock_drv.h                   |  7 +++-
>  include/net/xsk_buff_pool.h                  |  2 +
>  net/core/xdp.c                               | 40 ++++++++++++++------
>  net/xdp/xsk_buff_pool.c                      | 13 ++++++-
>  12 files changed, 80 insertions(+), 30 deletions(-)

Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>

Thanks for the fixes!
