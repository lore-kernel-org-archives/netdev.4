Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049739;
	b=TspM7H3W4S7Zv+NTzAORMrawzN2lKJFFo2HuaoQ6Mn4G/TkcMLC63LcXnK6k8w28ncLK
	 9whRyfnF4C5oosxoZC5tRynvtUgYDHwk4g6zulHbLsl3fFNuxE7V7dGGZEk14SEG4c91O
	 US3wbFtBMysEE3sJ7fJEs4ZCWfTj1kFsp87QWYeZObycJzoPkSr9a0eeqJ2Xr2ARfkXHs
	 txGsCigJAazpFM11aJylPQc69Q9/0N6NTFsCASOoiPda6YoibfdgpJz3xS+ZpEtzZI2SH
	 LJck9cXkU8Dr6b/k3BNkSfmlQ7rxsRcBz4LO2JprCQ0PB9mhd028pFgb+MtRCxvReGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
	b=XftAuE+Xq2p2G5PwBDRAWJSkh0sg9nKxwM/FLa6a6GvqGKME3RPCZTKW3Pj1T+Rjn8EU
	 IEb40Pmi/3nSnjy23Evn/ASxlvqgwvKD3iiW8XZE1sob3LOBbkR83s7BPgc5l83OJS5Gq
	 MnIj4oq3+TyyTa3zsFi586E5W2ZuVIe+myXKJH+rIVMuPRVtl5V2HsY0s0ELmZzT2bq5S
	 nQA3EO1fI6tgAAfFTnkTnKtyfLA/2q7oy7oiZGCnh2wPk7jjo5ppGFTiSCwyhe+ZJ2nWA
	 fULF/Au8mPSCxs/9hWWgVWHJp45EOMBzyUG7FX67HOf2gGEbRHXnzSme5271BrPAPMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="K/dESkz8";
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B68606A320
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B68606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K/dESkz8
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134f1eb00so141379226d6.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 06:42:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796049737; x=1796654537; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
        b=K/dESkz8m/4rUysFKeVY6Moohh1JKdkdKVAcwgUBnqUi5zvPwdKLHgGB+5OeoKQCA/
         bzJqLqEtdITEkPF9dVPd+BOTmx178Pq1Y6zFKgu00ycj7exjUcmqqR717x/FFMf/m9Cy
         q8R+oYRh/tpqSQOFHtb9n6fN2pCcNVAO63YynLOuFm3MX6fbzXb5OfyewnTF07MUwLXK
         kTZslWh7KkqNaJw1Y4GLj+/YrzH+8roTlI9or6O2oHZ6Z7LxfA+IhzcsQz3RuhqGCNAS
         9WlkL8FXUy2OxXe3YRKtzV6fDuo8+afzQ1NFxzpgZVx9SnYZ5ZxkcE9BifVdYwBXqf1E
         CCNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796049737; x=1796654537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM9uwE1EY5xsC6+GzgDv0VLEyjY1QzeLhojVMKZYwpc=;
        b=TQX/glSXLk3cnZ9nIn1hqksV78VwL4j4aEyYmCnz+ndnyvuWw5L/WOkUQRF5Rt7nsc
         pP0nglJVJMq98bVArTqTJ4RIqpDDxe3KNoVz3LpRGT3FGSTJkVknfAmf/A2PJ3/FobkK
         Lw8PafbY5Amx74p9Bk4/uWY06p+eep0Eu4Ojb8UtvHAOUJwu5xwt9p+1kPzycllbdZMu
         xCQTNwlPP1Ip1zF8xGIJUJlJZE+UoUUySzAOHwgJ4d3ADRcz7++rwwKNYHlVVOxFi1CT
         HPkHVYF65M/AFvhv+XFaMQMHZnu6btAXEooFmTBMGy1/5JuDuWR5Dowtrhx0JC8q32+Y
         MAsQ==
X-Gm-Message-State: APuU4Z/B82LCNYt9G2qK80qrCQrFZKBsZiNTJnC9dR8uI9aMHg/sXp4b
	Dln3ETqE81WnJaeIsLxWt/MASe1jT8yQ2SOR7n8e4VUjSzlSm+J4YU6Bi14ksABsF0QYrj2fHUZ
	t/DmLEIZVgw==
X-Received: from qkcbk10-n1.prod.google.com ([2002:a05:620a:72ca:10b0:945:fedd:e5df])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4443:b0:949:7c8c:54c7
 with SMTP id af79cd13be357-949bab7e84dmr6299979085a.72.1796049735977; Mon, 30
 Nov 2026 06:42:15 -0800 (PST)
Date: Mon, 30 Nov 2026 09:42:15 -0500
In-Reply-To: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261126-skb_refcount_overflow-v2-0-a6f600a5634a@kernel.org>
Message-ID: <willemb.135c84bda1f65@google.com>
Subject: Re: [PATCH net v2 0/4] net: skbuff: limit pagecache folio refcount
From: willemb@google.com
To: "David Hildenbrand (Arm)" <david@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Stanislav Fomichev <sdf.kernel@gmail.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Kiryl Shutsemau <kas@kernel.org>, Song Liu <songliubraving@fb.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Pedro Falcato <pfalcato@suse.de>, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

David Hildenbrand (Arm) wrote:
> Hi,

> This is v2 of the remaining folio refcount overflow fixes that should go
> through the net tree, ideally soon. They address the known cases where
> networking can still overflow the folio refcount by taking unbounded
> references.

> The series is based on Linus' tree, which includes the MM prerequisite
> c6c9a4c1c9a16 ("mm: limit pagecache folio refcount when splicing into
> pipes") that adds the refcount limit checks to try_get_page().

> More details in [1], but in essence:

> There are ways to overflow the folio refcount and cause trouble either
> by letting it go negative or letting it go all the way back to 0.

> This is particularly easy with large pagecache folios, where page table
> mappings can "easily" create many references. The MM changes limit
> references from page tables, GUP and pipes, and leave some headroom for
> races, other bounded refcount users etc.

> However, skbs can easily multiply folio references, so any such skb path
> that can take unbounded folio references must also obey the new limits: we
> must use try_get_page() to obtain an additional folio reference and handle
> failures accordingly.

> Patch #1 introduces skb_frag_try_ref() and skb_frags_try_ref() and uses
> them when copying skb frag references. Patch #2 covers rearranging
> frags. Patches #3 and #4 cover splicing pages into skbs and splicing data
> from sockets into pipes.

> We use existing failure paths where possible. Socket splicing returns
> the bytes already spliced, or -EFAULT if no data could be spliced because
> try_get_page() failed.

> Net paths that take folio references that I don't touch because the
> references are either bounded or the paths are not relevant in practice:

>   - skb_split(): each reference needs a new socket-charged skb.
>   - IP-TFS reassembly: each reference needs a new inner skb.
>   - io_uring zerocopy send: each piece is charged >= 4 KiB of TCP memory.
>   - kTLS software splicing: only transfers references from the pipe.
>   - kTLS device offload: pushing the record fails in skb_append_pagefrags()
>     (patch #3), so a socket can exceed the limit by about one record.
>   - AF_XDP zerocopy TX, nfsd splice reads, sockmap / sk_msg, espintcp:
>     bounded, or require privileges / special setups.
>   - Other driver-specific paths: not looked into for now, as I can neither
>     test them nor see if they actually trigger unbounded references.
>   - page_pool and net_iov frags: not pagecache pages.

> The original refcount overflow problem was reported by Anthropic; we
> knew that it was possible in theory, but didn't expect to have easy ways
> to trigger it. After fixing the splice issue, I used AI to identify
> other unbounded folio refcount users, and it flagged various skb-related
> paths. I made it actually reproduce unbounded references. These patches
> address the paths that were actually reproduced.

> I ran tests before and after applying the changes, using a kernel with
> reduced folio refcount limits. These tests focused on exercising the new
> error paths and checking that the refcount limits were respected.

> These tests covered AF_PACKET, nft dup, NFQUEUE, software GSO
> segmentation, TCP receive coalescing with dropped ACKs, and socket
> splicing.

> I also ran the following networking selftests successfully:

>   - net:tls
>   - net:udp_splice_checksum
>   - net:udpgso.sh
>   - net:msg_zerocopy.sh

> If there are any further tests I can run, please let me know; help with
> testing would be appreciated as well, as I only have access to limited
> hardware and have limited net experience in general.

> [1]  
> https://lore.kernel.org/linux-mm/20261112-refcount_overflow_stable-v4-0-ad3deef0bd23@kernel.org/

> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Changes in v2:
> - "net: skbuff: limit folio refcount when copying skb frag references"
>    - Fix skb_zerocopy() kernel-doc indentation
> - "net: skbuff: limit folio refcount when splicing pages into skbs"
>    - Mention nfsd connection teardown in the description
> - "net: skbuff: limit folio refcount when splicing from sockets"
>    - Propagate the error through an "err" pointer
>    - Document the skb_splice_bits() return value
>    - Update the description accordingly
>    - Drop Pedro's Ack
> - Extend the cover letter
> - The GVE issue sashiko reported has already been fixed in commit
>    3946899dbeac ("gve: fix RX page refcount overflow from INT_MAX
>    pagecnt_bias").
> - Link to v1:  
> https://patch.msgid.link/20261118-skb_refcount_overflow-v1-0-5551b4954c3f@kernel.org

> ---
> David Hildenbrand (Arm) (4):
>        net: skbuff: limit folio refcount when copying skb frag references
>        net: skbuff: limit folio refcount when rearranging skb frags
>        net: skbuff: limit folio refcount when splicing pages into skbs
>        net: skbuff: limit folio refcount when splicing from sockets

>   include/linux/skbuff_ref.h |  53 ++++++++++++++++++++
>   net/core/skbuff.c          | 117  
> +++++++++++++++++++++++++++++----------------
>   net/ipv4/tcp_output.c      |   8 ++--
>   3 files changed, 134 insertions(+), 44 deletions(-)
> ---
> base-commit: 63fdb511c27afcebce797e3db580b3534ddfa639
> change-id: 20261117-skb_refcount_overflow-75a0034e469e

> Best regards,
> --
> David Hildenbrand (Arm) <david@kernel.org>

For the series:

Reviewed-by: Willem de Bruijn <willemb@google.com>

Thanks, David. Btw, definitely no expectation that all sashiko low
severity comments get a response, let alone are addressed.

The series has a merge conflict. Just figuring out how to best
handle that, but an LGTM in the meantime.
