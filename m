Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307273;
	b=CsBrXjbDXqVn2OgyhyH6FiY02fIdWRR2hOUkQYJkkoSi9Q/es8qX7jlhUyZ8qIDJ3J7H
	 jG1pk+EYHtyMstLYrWNELuitF8OUdJiOG8JIeVAqrEnPhNwr3MTaubZe2wIPgKUqCyski
	 kSXVgGcjrT8WIx0WMUGqV2x2OyO/6dXrZI8B2Q7wusetKfDakI/3f2VsIEQELy5TUyMoK
	 hUaqS5JSCO5JNxCAP8X6K5hvmUK/xXquObc2sDTsNmHN5fzQngLeEjaLqu7vT/YO0ffsq
	 P4bpugCMpjI4ynOvOsGgzRzkRdZ7NF1lzrjPhUEwzR3MpRbg03i/SC/RGq7cKoAvSMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307273;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-ID:X-MBO-RS-META;
	bh=mQhYAkWzzhhLB8jIBwB4mZntNXncOkifS8iC4U/eJdQ=;
	b=LKm/q4DmZMetTaeqWO/m7uE4G4pswP94P2BM8/+yljL0lKXvDrV5wBUmJCd6zP99XsDq
	 tyBSj0+4mjQbJl80dE641p+7ItwF85sdU4SQhMbx7fNQBPDQ+BQ5PiU2yO7j5uUcu66g7
	 hA1tayf5o6XHWSl3x/wtkB1jmef8it64I+EcDXaymElqNRoTM+6DVcs9Bbk8CpJfiN7xw
	 ERzBhi+j7kDFeXMuuSqWorlvpVtMTKe9PGSQgpTPgThTMxOawoGoYR0bAdHB9NOwyIoJ2
	 pvB6qS0LdF2NcGSmdranx8TWZr3tcTNwQAHKPtkcAn/5APclt2kGo8jV7G9uuqYfdWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yXOnbOcr;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB9606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 04:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=yXOnbOcr
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jpNd94rLLzKmTQ;
	Tue, 15 Dec 2026 05:01:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797307261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mQhYAkWzzhhLB8jIBwB4mZntNXncOkifS8iC4U/eJdQ=;
	b=yXOnbOcrak4nd2MBebwbA8JIo5yukbaP+5A3P4husVeWksgNRN/y5SUo+TWDqUQb3nov1/
	8T2Uf5N9ffSdM8h8vxr2HYNBoj2cmXitEKvj/z0uuydQQF0YGrJE8G56BKtSZzr4CnbFQ8
	DMZbLku0Pt3YrbjR/dS9aoevQn8x3ASLr4SZ8LNjlLtQC/trHYl06YnnPrknuOIqiiRE7W
	209XsIbYL6hQ4/WkcToTSBcHdbLWxQ63C3M2IamVroFsXSlbX6GEQ+1/vlLd2TdqzNKN6k
	PzV3wIzbcuvr0NZRWWCxvkJ4Y7q7m8Bi8QdRMXAKliUaHth9q3Rj6crjJV9NrQ==
Date: Tue, 15 Dec 2026 12:00:59 +0800 (CST)
From: Ming Qing <a0yami@mailbox.org>
To: Ido Schimmel <idosch@nvidia.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, alex.aring@gmail.com, netdev@vger.kernel.org,
	"benquike@gmail.com" <benquike@gmail.com>
Message-ID: <1331519096.792538.1797307259970@app.mailbox.org>
In-Reply-To: <20261213165829.GA758459@shredder>
References: <20261210142959.254926-1-a0yami@mailbox.org>
 <20261213165829.GA758459@shredder>
Subject: Re: [PATCH net] ipv6: rpl: fix stale IP6CB offsets after in-place
 SRH rebase
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-ID: 77a7eecac6211836ff6
X-MBO-RS-META: m3589ansbghcjdf1n45on7sigra61uqr


> On 12/14/2026 12:58 AM CST Ido Schimmel <idosch@nvidia.com> wrote:
> 
> Please include a decoded backtrace in the commit message. See
> scripts/decode_stacktrace.sh
> 
> > 
> > The doubled ip6_input frames are the reinjection: the outer walk runs
> > the RPL rebase and dst_input() brings the packet back in.  The read
> > lands 8 bytes past the 1024-byte skb head (kmalloc-1k).
> > 
> > Recompute the layout-relative IP6CB offsets once the compressed header
> > is in place, the same way the segments_left == 0 path already updates
> > them.
> > 

Thanks for the review and the sketch.

Testing the preserved layout surfaced an independent pre-existing
corruption in the same rebuild: skb_mac_header_rebuild() memmoves
mac_len bytes to right before the new network header, and when the
rebuild shrinks the header area that region overlaps the old
chain's tail that the following memmove() still has to read - with
a two-segment RPL header over Ethernet the last 14 bytes of the
IPv6 source address are replaced with the MAC header, and the final
delivery fails the transport checksum.

Copying the chain first does not make the ordering safe either:
when the recompressed RPL header is longer than the wire one (the
swap target shares no prefix with the new destination), the chain
copy lands on the old MAC header instead.

The robust form keeps a private copy of the MAC header and rebuilds
it last; both geometries are covered by the reproducer matrix.

I found that Hui Peng's report [1] describes the same overlap.

I plan to split this into two patches to fix the two issues separately.

[1] https://lore.kernel.org/netdev/20260919210618.3028986-1-benquike@gmail.com/
