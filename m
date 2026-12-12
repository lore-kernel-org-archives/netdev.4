Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088299;
	b=4qMagsgof5IU6eDPfJxow0mybETPGEoE5jys0RMF318o4NV6YYu45cF+gSjKMS1Vv7hD
	 4T2graAuxRD9MvgK28BmI/ZShK5b/+HLZcqQFnSugPdQl05uYFjocDyRyxoc32prW8Qgm
	 oOXp8m9tMcmt/8oy7QFAAOf6LbYyEEySUBenJOkpj5uizL4WS3lO4E0sp6gVfBpJsowvM
	 0664+Nv3kTjHwsPq+UcNNdixCRcoOwRlw/HffxobzmNsdQD7f8ODOBei4W96cv6lO2pfY
	 CABGwnz5UMSzAFyN+tK/tksPBwT051QSG7PwTkEVVwGKjTUNavuu4TOb7nNyQfb6oaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088299;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qqpiuyMhpQ7z8ObsCyh3UhVDoyuCEfjd2iX+9/3OCjI=;
	b=NnVIi0/patDFx3NzVC+q/u5h3CKDn1Sw7X7cRumPPi2RJZ9aHSfKcjXHEJZPPMxp7ZeZ
	 Zf3yMylINgq2JkzH+r0tzmZ/OsdGF3cjLjTg/21bu25wTGN+BmNpcrJhAdfkOUjH2/4BS
	 EUYg4ym33wz4ZKD+7AklFVd9IY/EsJu7ezdOmNKp0yMG9lfb25MIFfsJ85ih8m9FGZQUX
	 cErz3kUz8j2n3KmjHJbZKHuYL80otvx746j1kve672/mEAbGPwH88gEwpkld8Io84OE1o
	 VQd6WL+EIzSUnoirhrqFvzhc/ys05PVb94+HVZX2ohgVoW+pDfItbuNMqRQw3QFoIIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn5ArB3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27797606A32C
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn5ArB3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1DE1F01565;
	Sat, 12 Dec 2026 15:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797088299;
	bh=qqpiuyMhpQ7z8ObsCyh3UhVDoyuCEfjd2iX+9/3OCjI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Tn5ArB3NyLygCR+yw/jBvFZa7Z+1uADsFf4yTrN7qjSZsN2EvDUI8kQ50xuoHDjYB
	 tcpQ2FLK8oZDLaSGiY14MYDzEQO61w5LTh0G6gbtnFexIpAioDnlXtbtb0f65NmBQL
	 l2LBrjsghq5UcYdRSJdsNRmD7g8HCsaVGtZT+DrMJIyXv5W+o8iomzNaFc4He0Xkvw
	 vwkkSFypEekodbpeBAEKH6fjxNnvFCqqrKVxR/exmd7v++IOFHYIXCkGDcTvW6GFeE
	 jbvwyqEL5XKex1dLw3nJHg+60w1EVUdSzlJg/XiZ74JSdULpAh4R5kGiK5pLapXotg
	 p9lZFAN89w+4Q==
Subject:
 Re: [PATCH net-next v2 07/11] selftests: xsk: send packets with Tx metadata
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:37 +0000
Message-ID: <179708829768.3148.8257331737274849251@kernel.org>
In-Reply-To: <20261208120959.1194255-8-magnus.karlsson@intel.com>
References: <20261208120959.1194255-8-magnus.karlsson@intel.com>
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

- [Medium] selftests: xsk: __send_pkts() calls tx_meta() without
  generated headers
- [Low] In __send_pkts()
  (tools/testing/selftests/net/lib/xsk/test_xsk.c), the new block…

--

selftests: xsk: send packets with Tx metadata

This adds tx_metadata_len to struct xsk_umem_info so the UMEM is created
with room for Tx metadata in front of each descriptor. It also adds a
tx_meta callback to struct pkt_stream. __send_pkts() uses the callback to
fill the metadata of each valid packet and to set XDP_TX_METADATA on the
first descriptor.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index b1b6a248e333f..75eb4ee929ce2 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -1464,6 +1469,14 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
>  			if (pkt->valid)
>  				pkt_generate(xsk, umem, tx_desc->addr, tx_desc->len, total_len,
>  					     pkt->pkt_nb, bytes_written);
> +			if (!bytes_written && pkt->valid && pkt_stream->tx_meta) {
> +				void *data = xsk_umem__get_data(umem->buffer, tx_desc->addr);
> +				struct xsk_tx_metadata *meta = data - umem->tx_metadata_len;
> +
> +				memset(meta, 0, umem->tx_metadata_len);
> +				pkt_stream->tx_meta(meta, data, pkt, total_len);

[Severity: Medium]
Does tx_meta() always see generated headers here?

The comment on tx_meta_func_t says data is the first frag with the
generated headers. However, pkt_generate() returns early for short
descriptors, before gen_pkt_hdr() runs:

    if (len < MIN_PKT_SIZE)
        return;

    if (!bytes_written) {
        gen_pkt_hdr(xsk, data, pkt_nb, total_len);
        ...
    } else {
        bytes_written -= PKT_HDR_SIZE;
    }

If the first descriptor of a packet is shorter than MIN_PKT_SIZE,
gen_pkt_hdr() is never called, but __send_pkts() still calls
pkt_stream->tx_meta() on that frame. The Ethernet, IP and UDP headers
it sees are then zero, or stale from an earlier use of the frame.

Later in the series, USO_INV_SPLIT_HEADER in uso_inv_init() hits this.
It keeps the packet valid, sets tx_meta to uso_inv_tx_meta and uses
desc_len[0] = hdr_len - 1, which is 41 bytes for IPv4 and 61 for IPv6.
Both are below MIN_PKT_SIZE and PKT_HDR_SIZE, so uso_tx_meta() writes
udp->check into a frame without headers, one byte past tx_desc->len.

The second fragment goes wrong too. It takes the else branch with
bytes_written = hdr_len - 1, so bytes_written -= PKT_HDR_SIZE wraps
the u32. The payload is then generated from a bogus offset, and the
missing header byte is never written.

Today the kernel rejects this case through the split-header length
checks in xsk_skb_metadata() and xsk_tx_uso_parse(), so the test
passes. Now suppose that check regressed and the kernel pulled the
last header byte from the second fragment. The packet would still be
dropped because its IP and UDP headers are all zero, and
tx_invalid_descs would be bumped anyway. The negative test would then
pass for the wrong reason, and nothing later in the series fixes it.

Should pkt_generate() spread the headers over the fragments when the
first descriptor is shorter than PKT_HDR_SIZE, as they would appear on
the wire? Or, if this case is not meant to carry real headers, should
the comment on tx_meta_func_t say that the headers may be missing?

[Severity: Low]
This isn't a bug, but would a sanity check on the headroom here be
worthwhile?

In __send_pkts(), meta is computed as data - umem->tx_metadata_len and
written through memset() and tx_meta(). Nothing checks that tx_desc->addr
has that much room inside its own chunk.

The TX address comes from pkt_get_addr():

    return pkt->offset + umem_alloc_buffer(umem);

umem_alloc_buffer() hands out frame-aligned addresses starting at 0:

    addr = umem->next_buffer;
    umem->next_buffer += umem->frame_size;

Suppose a stream sets tx_meta but leaves pkt->offset below
tx_metadata_len, for example at the default of 0. For the frame at
address 0, the memset() would then write before the start of the UMEM
mapping. For any other frame, it would write into the tail of the
previous frame.

Right now the requirement is only stated in the comment on
struct pkt_stream::tx_meta.

This can't happen with this patch alone, since no stream sets tx_meta
yet. Later in the series, pkt_stream_uso() is the only code that sets
tx_meta. It sets tx_pkt->offset = USO_META_LEN and
umem->tx_metadata_len = USO_META_LEN, so it meets the requirement.

Should future stream builders get a check here, for example
pkt->offset >= umem->tx_metadata_len?

> +				tx_desc->options |= XDP_TX_METADATA;
> +			}
>  			bytes_written += tx_desc->len;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
