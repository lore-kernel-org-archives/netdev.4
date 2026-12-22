Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951324;
	b=FWwyN+4k77rbEefxdw1LrezrmMRuS6F1KuQ9np+no2YRjDS40Co/du3vilqXveRAVq4I
	 sLRERloZlzgr/1eh5QBoaaYNDKYeImjPjsQWr+33aonf9mSjs03d0BhPvqMiHpnOZElIH
	 2aBl0L58xjQ8zdjs6leBPJuV3SoT5G+AcHSb8mWUdJK9ftH58P88Z5kBtO+MhoDbzodoG
	 hSAK5OWyDAGcmVfQo7ZMAmOcMMbIc3kTSSZmv8f+G8TiCQJdHzZEeZPbmKaRKhrp+nHOx
	 FyQ3wNCzdxxqwmxT2Q9ixM9gtY2Ti7G/DPZVMQjAeZ3IaRqvIWpjBhVGxOxU39yXzhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951324;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5S5BYMQ5yYwaTcWXWBGNwy9yHBSyWUQHojB8UfYbHE=;
	b=Fvw2EhinFoE1xzojUsJ6lWYRYCfNv+ydM+2KoitRtn4TNYli6kx0z1pFZIbrLqssbSDU
	 q+TILgL6bVK1k1pyDR4eMGQ2NQmhKKnD57irmQ3vrqOXBdHWUhgbhte3enCBES08geVYJ
	 GZDWQwBcWeK/M9L5adXrFOGcuz13KUBCgt0gDHXzzafoG5OUoF5Us6dz9AKWmu79sdhya
	 YeCABWloJMbSSMqDbJTlAYDjU7aCFhVRrmBVv/8sF5bFhZqrU7IX2WGL02BJWrMdMknH6
	 EHpCbMLvCJgsUN0MRBqtqslc9aFxALPyEVKgyZQ+pM6qrTTefl2Na+Aouzem9aJ+B+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fvb9SXHn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tApYzoYA;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE94606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 14:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE94606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fvb9SXHn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=tApYzoYA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797951323;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m5S5BYMQ5yYwaTcWXWBGNwy9yHBSyWUQHojB8UfYbHE=;
	b=Fvb9SXHnyqNDVgTyiRpU1yX0lXZTDm+1m+yioQCN/97tSw2wUGxqUSTTm079bx9fXoNmRw
	8cpLIz+a9ycFqhnXS7cWhhO1WpNR6BYc+MST/5ZyFdXAEsp6mJuwMyYW/0hc9DPk/otgLQ
	HnfGj4n6cR73iNICfOjdAP6IVxEAUes=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-7-dY6zEzgJNlSNzaNJpi9HwA-1; Tue, 22 Dec 2026 14:55:21 +0000
X-MC-Unique: dY6zEzgJNlSNzaNJpi9HwA-1
X-Mimecast-MFC-AGG-ID: dY6zEzgJNlSNzaNJpi9HwA_1797951320
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bbc86e1eb0so716933f8f.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 06:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797951320; x=1798556120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5S5BYMQ5yYwaTcWXWBGNwy9yHBSyWUQHojB8UfYbHE=;
        b=tApYzoYANvxzXU3kVF7T3n6MCUrebTGizrxDHwvuO5DJuh13uJeM2yS01T4J7YFuBT
         SiQsoKkh5zc8IdmiGFIGifIEkImhN3j/zn78zxgxZALnRg+dnM0TqEZK8VhCfK8XmCFY
         Z8CwIMIxr53urjJji3LgFz6Baqt2HfhXhsic1az4HWL5K7QavfXqd0XNmWPNQJL+Yu6W
         kITo3nb1xMCvIGvwyvJwqcNZRTo2Z5Tg5e7VwImCBCsH3WbyiMF1XkieFYu+zhUKtAmR
         UtYW9IfC5yV3krENocKlnum04PuubJcxVt+utSXo2mE+CLIxjDmyoesiqJ/YrfmxjetE
         blFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951320; x=1798556120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5S5BYMQ5yYwaTcWXWBGNwy9yHBSyWUQHojB8UfYbHE=;
        b=bGx+598ehad3clgkocDBZl5KYHW2xuWjrCeDighfdkEeniBgVug73knEAVdKNvt1nv
         hTheueLTQXLWDtlpASKP68FqYt44iAw0GblG41CKimdL+D130dZ8Dvjmhyxt4kR6tIMf
         MGYPuhC6eukNUsiz1Op9GdIrrsdyoTJj/KwhAE8IHwK9TMo9O2inGyg/5xYJT5LpTeJh
         zr833gM9RDVOwjXP0Q8IkRbfX5j1RcwGtdv0Llyxk8RzIyfUf6BCgUwTTgHEmZvSo50O
         yONiWlxUwopJR0mgMh9f2Ky8xf44hzSS8DdFTwo0m+lD8LK/jtaxzK5OVXOXgi4U9SMu
         DEbQ==
X-Forwarded-Encrypted: i=1; AL+hErHEUizDLthj9dvsTmkiGEblPiDn5kAau2b/dRL2onYp6yiOviJAEdMBQDU3sHnbEDtjDmbtL14=@vger.kernel.org
X-Gm-Message-State: AB4q+uFefQNhi4W3AFYufjWtK8UNR9mOuiqFesSyTcma1mQYvE96eMc3
	CbutVJs0xln8UnqN6F40VAJfXFLgWC9ePCpaMeTuR6miY8O7bP/0iyHig+Sv4vbhIpZTLGwre4X
	beQ4E0TnYw81YPXpYUQtxZqAg6FjdGTiTPg3vHVf3m2hZFZeytKSqhBunUqXPDW/y8A==
X-Gm-Gg: AZFdTZcYg13L8hfXGpkJWClSm//rej/goTkaAsTMEAza7KEvWAn3Z+zpaAbutUACc0U
	GqN5ShW2UxArPDfz0nVTrI9H/mTi1F1k7xnt6Kc5vPn4mPqiRMEbws/ywF7Ai9w/TPS5pqEfscC
	qJw0lqa+wbvlnNaDs+17RD6mLu43OC8dfT9V1v1zM2dtwhVRGbxbwPMmapJa/QL5G3vUlvwZuT4
	Ib2UgNVfBGsmnq5Cp/6x5XbXyIvjXsd2FqzGqVb+zGzNvDCVQJCLO52B8FzyZmOzq1UU/k9yftJ
	MDg+QllURWd8tHIIM+u86PYfSOKvKwAXqkWi/fOlGr78nDF7mnyKEuINVkNHYQIr8gmp8xU6dS6
	2zqM/Z9CFkXHKZjVQ/KY0IKiZjI7n+04fTuBSy3AyHdaH/1UWZmuqwvFFkQeXLIcPtpg7HDnH2i
	y4dImYPSpEyh9OYUisaKT55jUzqihkWt57rjTK4+fGbZ1XmVDFrU00UI0=
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr4879422f8f.34.1797951319987;
        Tue, 22 Dec 2026 06:55:19 -0800 (PST)
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr4879379f8f.34.1797951319564;
        Tue, 22 Dec 2026 06:55:19 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm19654007f8f.3.2026.12.22.06.55.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:55:19 -0800 (PST)
Message-ID: <8d480dc1-1696-4385-b0f5-72dd3186ee85@redhat.com>
Date: Tue, 22 Dec 2026 15:55:18 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4] ipv6: reject datagrams that leave no room past the
 fragment header
To: Dai Wenjie <3596417740@qq.com>, netdev@vger.kernel.org
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski
 <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>,
 Simon Horman <horms@kernel.org>, bo cao <treebacker@foxmail.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>
References: <tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A@qq.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <tencent_9AD5E4DCBA188B080FFC2B6AE25FF8BDFB0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 15:00, Dai Wenjie wrote:
> __ip6_append_data() does not check that fragmenting can make progress.
> When the MTU leaves only 8..15 bytes past fragheaderlen, maxfraglen
> collapses to fragheaderlen and the clamp below reduces datalen to zero:
> 
>      if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
>              datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
> 
> The paged allocation path (MSG_SPLICE_PAGES, MSG_ZEROCOPY) then computes
> 
>      pagedlen = datalen - transhdrlen - fraggap     (underflows)
>      copy     = datalen - transhdrlen - fraggap - pagedlen
> 
> where the two underflows cancel and copy evaluates to zero, while
> skb_put(skb, fraglen - pagedlen) wraps back to a valid size.  length -=
> copy + transhdrlen consumes nothing, so the loop re-enters alloc_new_skb
> and allocates one skb per iteration until the socket wmem budget
> (2 * sk_sndbuf) runs out and the send fails with -ENOBUFS.
> 
> The same state is reachable without the paged path: rawv6_sendmsg()
> passes transhdrlen == 0, so copy is zero rather than negative and the
> existing copy < 0 check does not fire.  It is also reachable through
> xfrm, because ip6_append_data_mtu() subtracts rt->dst.header_len from
> mtu for the first fragment and can lower maxfraglen after the entry
> checks have passed.
> 
> A 64-byte UDPv6 datagram with IPV6_MTU=1280 and a 1232-byte routing
> header (fragheaderlen 1272) reproduces this on 6.12.96: with SO_SNDBUF
> set to 128M, splice() burns hundreds of milliseconds of CPU and
> allocates about 514 MB of transient kernel memory before ENOBUFS.
> 
> Two tests are needed.  The clamp condition itself cannot be trusted when
> maxfraglen < fragheaderlen: if cork->length > mtu the ternary selects
> maxfraglen, the threshold wraps to 0xfffffff8 and the clamp is skipped,
> so a test placed inside it would never run.  That gate uses the same
> cork->length comparison the clamp does, so datagrams that fit in mtu are
> unaffected and are still sent as a single packet.
> 
> Inside the clamp the test follows what the loop does next.  Once the
> clamp has applied, the trailer add-back restores datalen to room, so the
> allocation puts fragheaderlen + transhdrlen + fraggap + trailer_len
> bytes.
> 
> On the paged path the payload is spliced by the append branch, which is
> only entered while skb->len < maxfraglen; the allocation branch resets
> copy to 0 for MSG_SPLICE_PAGES, so the arithmetic copy value does not
> drive progress.  The allocation therefore has to fit in maxfraglen and
> room must be at least need + trailer_len.  Equality recovers after one
> extra allocation round with transhdrlen reset to 0.
> 
> On the non-paged path copy is room - need and the existing copy < 0
> check covers the rest, so only a room smaller than need can loop:
> 
>      need_min = need ? need : 1;
>      limit    = paged ? trailer_len + need_min : need_min;
>      if (maxfraglen < fragheaderlen || room < limit)
>              reject;
> 
> The one in need_min keeps an empty datagram with room == 0 out of the
> loop on the non-paged path.
> 
> The paged flag is also set by MSG_ZEROCOPY and by UDP_SEGMENT.  Both
> zerocopy paths require csummode == CHECKSUM_PARTIAL, which in turn
> requires headersize == sizeof(struct ipv6hdr); fragheaderlen is then 40
> and room stays far above trailer_len + need, so the test passes for
> them.  With xfrm the first-fragment mtu is lowered after those entry
> checks, so such datagrams can still be clamped, and the test then
> simply passes.  UDP_SEGMENT sets paged regardless of checksum mode but
> builds with mtu == IP6_MAX_MTU, where room is likewise huge.
> 
> A zero-payload datagram of exactly mtu bytes is never clamped and still
> works.
> 
> Tested on 6.12.96.  With IPV6_MTU 1288 and fragheaderlen 1272 the first
> fragment has room == need == 8, and a 200-byte splice() completes, which
> exercises the extra allocation round above.  With a transport-mode ESP
> SA (cbc(aes) + hmac(sha256)-128, ::1) so that trailer_len is 33,
> and IPV6_MTU 1320 (first-fragment mtu 1296, room 16, need 8), the paged
> path returns -EMSGSIZE instead of looping while the non-paged path
> sends the same datagram; the SA packet counters were checked to confirm
> the datagrams were actually transformed.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> 
> Found by manual inspection of __ip6_append_data() that started from
> CVE-2026-53362 (736b380e), with LLM assistance for the initial code
> reading; the analysis and the reproducer were derived and verified by
> hand.
> 
> Signed-off-by: Dai Wenjie <3596417740@qq.com>

No empty lines nor comments in the tag area

> ---
> Changes since v3:
>   - make the in-clamp test branch aware: the paged path requires
>     room >= trailer + need, the non-paged path only rejects a room
>     smaller than need.  This answers the two medium findings of the
>     v2 review: datagrams that fit in mtu are no longer rejected, and
>     the trailer is no longer subtracted from the bound for non-paged
>     sends.
>   - the window test stays outside the clamp because the clamp
>     condition itself wraps when maxfraglen < fragheaderlen; datagrams
>     whose fragment headers exceed mtu are covered by the entry check
>   - tested the equality case and both paths with a transport-mode ESP SA
> 
> bo cao's v4 addresses the same guard at function entry.  This series
> checks after ip6_append_data_mtu() has lowered mtu and includes
> dst.trailer_len, which is what closes the paged + ESP case: with a
> transport-mode ESP SA, a first-fragment room below trailer_len + need
> (8, 16, 24, 32 or 40 on the 8-byte grid) still loops under the entry
> check.  If both land, the in-loop test is what covers xfrm.
> The bound follows need rather than a fixed amount of room: with a
> 16-byte fragmentable destination option, room 16 and need 24 is
> rejected here, while an entry check requiring room >= 8 admits it.
> 
> Changes in v3:
>   - gate the window test on cork->length > mtu, so datagrams that fit in
>     mtu are not rejected
>   - keep a window test inside the clamp as well, since room has wrapped
>   - move this changelog below ---
> 
> Link: https://lore.kernel.org/netdev/tencent_E8EFDDA8E6F376CED84FD8F4FF4FB3EA0205@qq.com/
> ---
>   net/ipv6/ip6_output.c | 37 +++++++++++++++++++++++++++++++++++--
>   1 file changed, 35 insertions(+), 2 deletions(-)
> 
> diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
> index 50b41be5d..2549abdf4 100644
> --- a/net/ipv6/ip6_output.c
> +++ b/net/ipv6/ip6_output.c
> @@ -1610,8 +1610,41 @@ static int __ip6_append_data(struct sock *sk,
>   			 */
>   			datalen = length + fraggap;
>   
> -			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen)
> -				datalen = maxfraglen - fragheaderlen - rt->dst.trailer_len;
> +			/* When the datagram has to be fragmented the clamp test below
> +			 * wraps if maxfraglen < fragheaderlen, and is skipped.
> +			 */
> +			if (cork->length > mtu && maxfraglen < fragheaderlen) {
> +				err = -EMSGSIZE;
> +				goto error;
> +			}
> +
> +			if (datalen > (cork->length <= mtu ? mtu : maxfraglen) - fragheaderlen) {
> +				unsigned int need = (unsigned int)transhdrlen + fraggap;
> +				unsigned int room = maxfraglen - fragheaderlen;
> +				unsigned int trailer = (unsigned int)rt->dst.trailer_len;

Please respect the reverse christmas tree order above.

> +
> +				/* With the clamp applied, the trailer add-back below
> +				 * restores datalen to room, so skb_put() asks for
> +				 * fragheaderlen + need + trailer bytes.  On the paged
> +				 * path the payload is spliced by the append branch,
> +				 * which is only entered while skb->len < maxfraglen,
> +				 * so the allocation has to fit in maxfraglen.  On the
> +				 * non-paged path
> +				 * copy is room - need and the existing copy < 0 check
> +				 * covers the rest, so only a room too small for need
> +				 * can loop.  maxfraglen < fragheaderlen leaves room
> +				 * wrapped; test it before room is used.

The above comment is too verbose to be useful.

Also sashiko comments look relevant.

/P
