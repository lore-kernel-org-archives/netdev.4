Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652147;
	b=njwdozVniHldbIZuKq7b0bam+zKcJvKOZLb/l7Sn9hUbi6NbLo1/YIB7kUsb9omtRPwS
	 QeXSvdSosKX3PMPfFK1wn0jvZYJc81A4cCiVlLzD4NwMRg54G2WF+LGSpAC8fCB/dbQji
	 L8p6oDHjHzRQDRYDizMGCKnxGfuncE06rPfE8kj8Fm10B4lXrdKA2UZDDWzOhymoDjVCS
	 b3GqAyPpza0vktKTjI7mPsQXuILy7RfNWOVeVS4ui4I4cztWAshj0N6DAqYfT5p56K1a5
	 bGdE6zbrFUQfYHW9Y39ElKNcPYzph53BZqnBwNu0Jk/uaD2qvkKoTZwU1jhDwDpxr4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
	b=C9lj8RklNixzyGJIDX65RYAvAta5ZA5PWF2fDld/Bwvc3oUTMdu5EIfQfy/s0Yn1ESwr
	 9l3Xhl1RRyPhcX13SM7yNeDLzBVUFv6dalOu6VuF8DgIKCwrXQjnD2waWOiTqk+ibluux
	 tIN3qUulnqaB4DOT/HbVokuHRIEai/5sclloLhliG45w3QuRabjYyjJJY1uoec9Cw3nle
	 WJIWGzDbPBNTrYiCl8R5IAggJlkw/0Qa4mKw2F2KYV0TzG5/cDKxLrVtqjtcbJlMJXp+6
	 /diF4hc+B5CAo5OmOzaSkd7I3dUy/jlhxcU9J5YPORjB9EN4zF7rbYSQyYr8dBNwE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E35606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69E35606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ci5r7hbh
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5607a298a75so85831191cf.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798652146; x=1799256946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=Ci5r7hbhOacZFipkSH29VFNhr2PxsXv9FqSGj81herwIjnzZVyco/6gW2lt8T3vdft
         +pwbrUATJ52OWhfQlnqqR84IDyfkSUT2L7+celS7oWRDmgBMTCQKGMzoE/StF/YmHpkB
         k2WVlpwoqOmBME33LT/dxi1EMk2YTLlYIHFnb4KZtsBRd/nWd718GtvE3H/eudNCbzHj
         1Z+zJFnpsPki+GCURb0QyfE7+4TKlxZPQ8IwPmB1EPUaSXgXWgZqqN76pKM3awh/I8cm
         BW0U/4Wj0eYv9yDioK5Ly3micu0OEQ5teKiqTm7xVNfleJnNP1YjiJvfumv6APjGhUAl
         hgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652146; x=1799256946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=He8E9gD45lHkdjegtfDtkHAr7/QLGiEa6R6F3zEOTfE=;
        b=NKuf1CA1jT4ZMZUtORNc6nd6wLJeGeR7QUNFGYLyGToQc8B1fUwU0Ia9myqPqMpbPR
         /19StQUCShShRRH4mog6LziVg6zrv4gYZjRngElKCnX/2updeQ9jPmGAKaIixCkZgMJ1
         LhXsgDUxr4ws9s+5edFIS1BXkkJU4YVTwB1dgWiHoGe2QbCQShgPIQZ4yWrvZK6z7uWz
         5UY/LxLqkLPdCnEzvEdQF088BfLJmLoaIVA+/3z60rf1gxhPmx8UoLUQ531mzWczQmvg
         YCBs4DHhXXBfko6vgxeuN0HeR+fK6BJirOXInBnUU026wwfo0XgTuGxfHddGDt1/Tsh4
         NaIw==
X-Forwarded-Encrypted: i=1; AL+hErHABjJot0FxSMAsedXkNHgwWhZ8bTmxBO3jC//ROmCK1kc1wnkc0sYy/IMQ1F3cQaXc7kb7bWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKGabK9ebQNsfzaIktT6vXg1G6Hgdb3frVwGZggvzLR333Wtno
	5p69T5TKU/KV/SuilaGg0up1czR2PeDZeQW1PqjwVcqbcaDXGArsRYHg6iHEiRG9R2zoLTJwQBI
	wbggBw+nlSw==
X-Received: from qtcoz4-n1.prod.google.com ([2002:a05:622a:e3c4:10b0:560:7838:9dff])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1649:b0:560:70d0:99a0
 with SMTP id d75a77b69052e-5608f4d7a0bmr459106671cf.36.1798652146013; Wed, 30
 Dec 2026 09:35:46 -0800 (PST)
Date: Wed, 30 Dec 2026 12:35:45 -0500
In-Reply-To: <20261222143944.586571-1-a879650736@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222143944.586571-1-a879650736@gmail.com>
Message-ID: <willemb.1237da85d9cf9@google.com>
Subject: Re: [PATCH net v4] udp: gso: preserve outer pseudo-header checksum
 for non-partial GSO segments
From: Willem de Bruijn <willemb@google.com>
To: SiyunaSun <a879650736@gmail.com>, netdev@vger.kernel.org
Cc: alexanderduyck@fb.com, bpf@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, Siyuan Sun <a879650736@gmail.com>, edumazet@kernel.org, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="utf-8"

SiyunaSun wrote:
> From: Siyuan Sun <a879650736@gmail.com>
> 
> When forwarding TCP traffic over Geneve through a bond, a second round
> of software segmentation can produce packets with incorrect outer UDP
> checksums. The receiver drops these packets.
> 
> skb_segment() can return a UDP tunnel child that remains GSO without
> SKB_GSO_PARTIAL. If the inner checksum is CHECKSUM_PARTIAL,
> __skb_udp_tunnel_segment() calls gso_make_checksum() and overwrites
> uh->check. Non-partial GSO segments need the pseudo-header sum in this
> field for a later software segmentation pass or hardware UDP tunnel GSO.
> 
> Keep the pseudo-header sum on such segments. Continue calculating the
> checksum for non-GSO and partial GSO segments.
> 
> Add a veth/bond/Geneve forwarding selftest that exercises the two-pass
> software segmentation path for IPv4 and IPv6. Disable TX checksum
> offload on the bond slave so that the receiver checks the outer UDP
> checksum in both cases.
> 
> Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
> Cc: stable@vger.kernel.org
> Cc: steffen.klassert@secunet.com
> Cc: alice.kernel@fastmail.im
> Assisted-by: OpenAI Codex <noreply@openai.com>
> Signed-off-by: Siyuan Sun <a879650736@gmail.com>
> 

The fix LGTM, but please resubmit as a series with the selftest in a
separate patch. That should not be backported to stable. (see also
maintainer-netdev.rst).

pw-bot: cr
