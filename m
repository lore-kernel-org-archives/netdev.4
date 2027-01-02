Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922435;
	b=xBOFgY208KfYFVxqVJC23K6WPXbbvtKQPB61Jd+FEzFh0WHUYpP+AmH6l37u2I+Vz/XG
	 7nJE+r+QYET52OftYozAJlHKRv5WLSmZyxX59ArBsv9gdllH4xoLuXi9XTjvIUXCYHuzs
	 O7Ycmy4P4dvobGY8JACh0GGy88I2cvCqsQMGBfS2CXdqwi5wde1PDMbdFwP2fBjqwZgGY
	 SM+kU7rj5Mu07jRnDebSmWIxh3j2WVe6W5RvX3/2NkzK4KZmLwVYFTRSwLbnUqs97syYo
	 KQp/yVIeFqFGkJ5MUN5B6ReNfr2wX1BZU+DVo1pnX8fIGZ35X8MQuxfnYP38kZM/Oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922435;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w1P5XCJNAj/VyPZZnQhF/AUhDAOjwYZzPgM1XAeS42s=;
	b=0I/Se2nxt6K25JpHPcmwPr8GQ2Rg4sF9nd3zvHmvDFOWr9ZGxHNPpNmUnPY86x2TJVUH
	 QCa75ngrQVph+1q2uk6sp42SLEc/HFWHp9HtZaLfSifiadS1u28DyjcM0zNdcszehur4o
	 bTa9r0/MwMDDzmoY6yyL9t7c9G//qxtuOVPRURL/HkVw+y0T490KoLVbeVsoyts87Ssfe
	 2gT8owN3KidbDeM0f3h9WtmMw3SXB54t7XwaT8YGJPFwRqAXkOlRJn14BRLcfBitLlUyi
	 aHYH4KdBDptwAZHuQCQ4Mti0XxpaUISDRGdBkMTRke4NMemRcv9ZC3HsVV5TB2syLHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6C70Pm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6BCB606A31F;
	Sat,  2 Jan 2027 20:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6C70Pm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E83711F000CA;
	Sat,  2 Jan 2027 20:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798922435;
	bh=w1P5XCJNAj/VyPZZnQhF/AUhDAOjwYZzPgM1XAeS42s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=c6C70Pm1DumavfSpnbaOpAef4yWUBo9SOJYLDlm8eeexCzNQqD8r8M4HiEjLV6eII
	 vQDRUhuPEATSMneylGKHOBoCnap8XBAVd9yJKpsNz6jcFnF2VFKlI1At7dnT3SnqiL
	 CzFZNohE5vVOiJI0d5G2UJYOanZyGlI8OJbDTv/IG39JXzHn5wntCIT2BOpXahEG3u
	 gkANkbEHs/DKMtDtNo+l+fJuETcaziDl8U+gYu3a2MDvZq1uKfF+0hWO/8jgRCpM6o
	 YtSrQ/EAq5grz4Srq+JreTDhRGz0leks7uqfxjwTl3mxL72Eoqkh81lSwiHfz5Dlt/
	 4coAmvywea+0A==
Date: Sat, 2 Jan 2027 12:40:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko
 <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Neal Cardwell <ncardwell@google.com>,
 daniel@iogearbox.net, kernel-team@meta.com, Mykyta Yatsenko
 <yatsenko@meta.com>, bpf@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 3/6] net: Move sk_bpf_storage to the
 sock_read_tx group
Message-ID: <20270102124034.0475a3ab@kernel.org>
In-Reply-To: <20261217-sk_storage_prefetch-v2-3-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
	<20261217-sk_storage_prefetch-v2-3-20d342ea2f4f@meta.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 09:26:46 -0800 Mykyta Yatsenko wrote:
> Egress BPF programs that use sk storage read sk_bpf_storage for each
> packet, and the next patches read it before each TCP transmit. The
> field is in a cache line that the transmit path does not use otherwise,
> so these reads often miss. Move it to sock_read_tx, which
> tcp_sendmsg_locked() reads already.

Why Tx and not RxTx? Presumably both directions can use the storage?
Also why not add it at the _end_ of the group? On a Fedora kernel you
seem to be bumping sk_validate_xmit_skb to the next cache line.
