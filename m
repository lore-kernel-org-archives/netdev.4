Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790073;
	b=G3++wLFjQxAj6Jn9+QUpdLGjusn+fVMSmWfhP8DxhZk7OGdhNIuO5KRvlEz43LMcs1of
	 JWji9f21AJwRB+hxYnoPBjoDkYjbggbHHRoAjv0ivDM7lzb3wOKA0h+75Gs9mYNKI+xnN
	 poShJk+zqFWzOV5v/uBF9r4+N1Gq9if0PQ/AOYmDMP40+bUk5EBk8la0AQeefLf1Zzxpf
	 hDUt1utsqkEPCwoTGrCJd60j6vpM3+3wJcexUViqq033PeQQiiD3WboM0lj3uPjkjVkDm
	 LySmidC+rZCAFlTYPNUrrjmOEtvR2YJk+/Ssh/Wq1Lsw9v2VWzyAxlt4U7wLYqatEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=0RqeXwvQzNwEP+5caJejqvlB+zhL13cfJtt/HfXy3Wk=;
	b=mlhbVqyqw+JIuJCJR22WoXPnZGVxnAroZHHscWz0ZdWmb8Rwv4ZOXE6FEEEVgEL+7Me1
	 0VjACsUOtxIvg9yslqYixJNn6c115uU2ecZIJb3k0V3tYIyFU/DdHm816iaGmcfB+ZHDn
	 XokSBC7aFLD8o0ORtNorGnGGMOckrnF2JAdMhnHl1ql38wkA+2OnYv9KtdUxGVUXxseS+
	 dl2tXZplIHa//NQJe2uwczIjfr6rX5SetdwbAicO8No8j9DyPVOxA2f0fU7+MvA4oSmeB
	 QZMBKFBlM6qFK5PBaVvZVhLf589QWAso+2ZSn4M59R/RwIajRQcfKXr/d6bgi9S+VvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aAtEKGJO;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEB9606A33B
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 04:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEB9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aAtEKGJO
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso87779285a.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 20:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796790072; x=1797394872; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RqeXwvQzNwEP+5caJejqvlB+zhL13cfJtt/HfXy3Wk=;
        b=aAtEKGJOfm7/NOXycdxiGCQXWcej4WdmyOJJkmJFN5L5DXUDSLJgN/jVXHsp6s3JX5
         roY+NmY/soGr71soQfoakNmIN9Fefe2miRpTJTaKyGH+XPweMatC2f8OqbWbFhFZrPQk
         SjnLwpOP7km99iHgEOwhrwwZlp5ZSQ60SOKhTTDCxx7OPsxZcMeU6PO6U1cuuGVcnPYn
         PGAoLWTYCEs7O49imY+bgOJ2X9FjCjKsg+4VPyA6x5ytuGz2jhkbplUC407utpH88mqy
         bzbxUQNqaoRAqUeU7L7jIMOrGd3BWmU7OYxSLa3GrsE59hVv3X+lG4AoJ3mxBwki7/XN
         8QZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796790072; x=1797394872;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RqeXwvQzNwEP+5caJejqvlB+zhL13cfJtt/HfXy3Wk=;
        b=tgIBxTVJslyo5MmwJHrYUS6VBoHILGpF2yP5G9yLmPxbpoiUr59XjWriFqNkICvlpv
         6UHfH+A2wlUKRBbx/jeVsLGHcAExxEkR7MtdTB7YXKnjJxCdNDpQwuCouEXJeiUuLPJt
         aUmf88UzWnicJtodQQoOuE2+RO4BBt03+QpgzwlP/53fIet6vkj5UqZAGf4J3b6RwQVE
         5cLKcrXd4CrQp7b9fCMIyWdJ2f3XnNliAKhd/sh5zRz9Rj9t1tnDyi+nEJIXY3KO/e2O
         dyaCSUAaIaNLQOrBvo6qqAH7ztWO5Ty1qgL34PjqI89nF8B0IyuYXeSn8LYY+ox/05Ss
         Qrpw==
X-Forwarded-Encrypted: i=1; AL+hErH5oA24ZhPze8/FtRKPDh+nNJNkikdl1ZRYfjmiwGgotg3nu+vqNH1seKe/my4l2BD4RFgcfqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AIupF+KPMxatqLDVkFRGoYospomXjGZSkZJ1Ds4OzA1iBxV2K
	4fsrRqpJQGbt+yB2Ef1mC+krhhH1d4XMSQJf4q1c99ANN49KSLecJZxhWOHnDQK3/YHp5/bH5cg
	x+v9LZqSPcQ==
X-Received: from qvbrd6.prod.google.com ([2002:a05:6214:4ec6:b0:921:6405:b9a0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2710:b0:948:48b8:6738
 with SMTP id af79cd13be357-94ac2ea7926mr262664285a.7.1796790071568; Tue, 08
 Dec 2026 20:21:11 -0800 (PST)
Date: Tue, 08 Dec 2026 23:21:11 -0500
In-Reply-To: <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com>
Message-ID: <willemb.269cbda263ff@google.com>
Subject: Re: [PATCH net] sctp: validate SACK gap-ack block ranges
From: Willem de Bruijn <willemb@google.com>
To: Shawn Shao <shawnq1@163.com>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Shawn Shao wrote:
> Hello,
> 
> sctp_sack_update_unack_data() subtracts each Gap Ack Block's width
> from a 16-bit count of outstanding DATA chunks. The SACK path does
> not validate that the ranges are well-formed. With one outstanding
> DATA chunk, an established peer can send a SACK with start=65535 and
> end=0; this makes the reported SCTP_STATUS.sstat_unackdata wrap to
> 65535.
> 
> The patch validates Gap Ack Blocks before processing the SACK. It
> discards zero, inverted, overlapping, or out-of-order ranges. If a
> well-formed block acknowledges a TSN that has not been sent, the
> association is aborted as required by RFC 9260, Section 12.4.
> 
> The trigger requires an established SCTP association and a SACK with
> a valid verification tag and CRC32c. The demonstrated issue is
> incorrect protocol accounting observable through getsockopt().
> No crash, memory corruption, information disclosure, or privilege
> escalation was observed.
> 
> Gap Ack Block offsets are relative to the Cumulative TSN Ack, as
> defined in RFC 9260, Section 3.3.4:
> https://www.rfc-editor.org/rfc/rfc9260.html#section-3.3.4
> 
> Tested source revision:
> HEAD commit:    7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> git tree:       194227446ae61b4971eea1b7bed06856fe3cc477
> source version: v7.3-23903-g7cd8495c0f162 (Linux 7.4.0-rc4)
> compiler:       gcc 11.4.0, GNU ld 2.38, GNU Make 4.3
> QEMU:           6.2.0, x86-64 TCG, one vCPU
> 
> The complete console logs, kernel configuration, reproducer, and
> reproduction scripts are available here:
> 
> console output:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/console-output.txt
> kernel config:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/kernel-config.txt
> reproducer:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/poc.c
> PoC build script:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/build-poc.sh
> initramfs builder:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/build-initramfs.sh
> QEMU runner:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/run-qemu.sh
> patch:
> https://gist.githubusercontent.com/shaos26/08241891ab01c14e900a41e9b09cb4b4/raw/32b58cba46b785e30df07414ed0ef7f25045ccd9/fix.patch
> 
> The reproducer uses a TUN device to emulate the SCTP peer. It sends
> one DATA chunk and then injects a SACK for the selected mode. Build
> the kernel from the tested revision with the supplied configuration,
> then run:
> 
>     set -eu
>     work=$(mktemp -d /tmp/sctp-sack.XXXXXX)
>     cd "$work"
>     gist_id=08241891ab01c14e900a41e9b09cb4b4
>     gist_revision=32b58cba46b785e30df07414ed0ef7f25045ccd9
>     gist_base=https://gist.githubusercontent.com/shaos26
>     gist=$gist_base/$gist_id/raw/$gist_revision
>     for file in console-output.txt kernel-config.txt poc.c \
>         build-poc.sh build-initramfs.sh run-qemu.sh fix.patch; do
>         curl -fL "$gist/$file" -o "$file"
>     done
>     git clone \
>         https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
>     cd linux
>     git checkout 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
>     mkdir build
>     cp ../kernel-config.txt build/.config
>     make O=build olddefconfig
>     make O=build -j"$(nproc)" bzImage
>     cd ..
>     sh ./build-poc.sh poc.c poc
> 
> Run the baseline modes against the unmodified kernel, then apply the
> patch and run the same modes:
> 
>     run_modes() {
>         prefix=$1
>         for mode in gap range overlap valid nogap; do
>             sh ./build-initramfs.sh "$mode" "$PWD/poc" \
>                 "$PWD/linux/build/scripts/gen_init_cpio" \
>                 "$PWD/initrd-$mode.cpio.gz"
>             sh ./run-qemu.sh "$PWD/linux/build/arch/x86/boot/bzImage" \
>                 "$PWD/initrd-$mode.cpio.gz" \
>                 "$PWD/$prefix-$mode.log"
>         done
>     }
>     run_modes base
> 
> Apply the supplied fix.patch and rebuild the kernel:
> 
>     git -C linux apply --check sctp.patch
>     git -C linux apply sctp.patch
>     make -C linux O=build -j"$(nproc)" bzImage
>     run_modes fixed
> 
> The modes are: gap, an inverted start=65535/end=0 block; range, a
> start=1/end=65535 block that acknowledges unsent TSNs; overlap, the
> same one-TSN block twice; valid, one block acknowledging the sent
> TSN; and nogap, the same SACK with no Gap Ack Blocks.
> 
> Observed sstat_unackdata, SctpInPktDiscards, and SctpAborteds:
> 
>     baseline gap:       65535, discard 0, aborts 0
>     patched gap:            1, discard 1, aborts 0
>     baseline overlap:   65535, discard 0, aborts 0
>     patched overlap:        1, discard 1, aborts 0
>     baseline range:         2, discard 0, aborts 0
>     patched range:  association aborted, discard 1, aborts 1
>     baseline valid:         0, discard 0, aborts 0
>     patched valid:          0, discard 0, aborts 0
>     baseline nogap:         1, discard 0, aborts 0
>     patched nogap:          1, discard 0, aborts 0
> 
> The association stays established for the inverted and overlapping
> ranges. The range mode closes it because that block acknowledges
> TSNs not sent. Both valid controls continue to work.
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> 
> Thanks,
> Shawn Shao
> 
> ---
>  net/sctp/sm_statefuns.c | 24 +++++++++++++++++++++++-
>  1 file changed, 23 insertions(+), 1 deletion(-)
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index 6a4205de0aa69..79d297af661d4 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -3457,7 +3457,11 @@ enum sctp_disposition sctp_sf_eat_sack_6_2(struct net *net,
>  {
>  	struct sctp_chunk *chunk = arg;
>  	struct sctp_sackhdr *sackh;
> -	__u32 ctsn;
> +	union sctp_sack_variable *frags;
> +	__u32 ctsn, max_offset, last_end = 0;
> +	__u16 num_blocks, i, start, end;
> +	static const __u8 err_str[] =
> +		"Gap Ack Block acknowledges a TSN that has not been sent:";
>  
>  	if (!sctp_vtag_verify(chunk, asoc))
>  		return sctp_sf_pdiscard(net, ep, asoc, type, arg, commands);
> @@ -3497,6 +3501,24 @@ enum sctp_disposition sctp_sf_eat_sack_6_2(struct net *net,
>  		return SCTP_DISPOSITION_DISCARD;
>  	}
>  
> +	/* Gap Ack Blocks must describe sent TSNs in ascending order. */
> +	frags = (union sctp_sack_variable *)(sackh + 1);
> +	num_blocks = ntohs(sackh->num_gap_ack_blocks);
> +	max_offset = asoc->next_tsn - ctsn - 1;
> +	for (i = 0; i < num_blocks; i++) {
> +		start = ntohs(frags[i].gab.start);
> +		end = ntohs(frags[i].gab.end);
> +		if (!start || start > end || (i && start <= last_end))
> +			return sctp_sf_pdiscard(net, ep, asoc, type, arg,
> +						commands);
> +		if (end > max_offset)
> +			return sctp_sf_abort_violation(net, ep, asoc, chunk,
> +						       commands, err_str,
> +						       sizeof(err_str));
> +
> +		last_end = end;
> +	}
> +
>  	/* Return this SACK for further processing.  */
>  	sctp_add_cmd_sf(commands, SCTP_CMD_PROCESS_SACK, SCTP_CHUNK(chunk));
>  
> -- 
> 2.43.0
> 

Please add an appropriate Fixes tag, address the Sashiko findings
(including the drop semantics, RFC reference, and email-formatted commit
body), and answer the sinfo query in v2.

pw-bot: cr
