Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643556;
	b=abt5netTmy19caFyziV0INo7gf+RdvLV92V4kL18FLf5TOGaUht8r57EPz2eZJcd7+20
	 8xY4c2hDF38X6senhPOscZvbG2ZDGow5WuJBAu2aIo2xgadm47+KB8rK6JskbYEmYbn15
	 0Rgn2Bhfwk+6JBMFXfpXyQe2WIaU2ymkCCkH2Txm49yxHXWyV1DFnEcwLyPJz0BIWz05R
	 LeJqihW3AlrOdKLtm46Tp/D85o3T/AdssCHQMM98Cg7lnwZn7pqkxy3bmIMYZ+8wIC6qU
	 6QC1QV/OrOJES5m2y1sMYvMtZ+hGLeshZxpRxIDnQkBQJBAq2kPtdqOO5ysVOFrnPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643556;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0idxpZhu32gNFqjm5gnug5yBXJuwU1V0X/ZKG83HgTk=;
	b=aIwf5OG0EiM+sBw6TUIu6FKVFjZ7pqX8+oJ2IcZp46ZGs+NM5byVEwrIAFyRBm6vaqkt
	 Hj5jP3+Akrcbmg91+jv4kkfOIgI/KJWT2Bd3oZB4WXCvEmODVznKDKVhaftnR11ZrTWVg
	 UJ/qabY9yDXvLOz0KAYV8mvqaNPeV2RGykOhuUqdnSgzafJfk1ZYBk2LY898pZ11lf7Sd
	 dTZK3/RODIJu65P5sP/JV5xsAQtnWbM4o6bmVP6O831LHeFepROs1yvv79qZfUJdlN0QM
	 pjLqigL6xTzJBJGQ73MNtL23TBT3JWrIgPvYfYBDIsUeneKQK+H9SSDPiZ+PpMFwerA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SXcmUoQC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d5Dl6gik;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F42606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 11:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SXcmUoQC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=d5Dl6gik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796643554;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0idxpZhu32gNFqjm5gnug5yBXJuwU1V0X/ZKG83HgTk=;
	b=SXcmUoQCwUl2UWwh7+hEmMBDBXfcUzyvbVRBw2bO05hOxIxSa6Xa0fXu1K5icnvw2NdNEJ
	AT3j4uC4ucX231cAYZLhFLGixSQfZsbbA269EPAJBi3ATj9iL0ydVOY7vh29z2J2kDifjk
	zCQAVSIx81YYNIl/9k1inO6JJtANK2E=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-139-LN0PfnbGMy2ovHt9k2cy5w-1; Mon, 7 Dec 2026 11:39:12 +0000
X-MC-Unique: LN0PfnbGMy2ovHt9k2cy5w-1
X-Mimecast-MFC-AGG-ID: LN0PfnbGMy2ovHt9k2cy5w_1796643551
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48c6a1d4034so2315914f8f.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 03:39:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796643551; x=1797248351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0idxpZhu32gNFqjm5gnug5yBXJuwU1V0X/ZKG83HgTk=;
        b=d5Dl6gikF72oCHJFHpCwVc5NfrLZjjK7yW43HUt4879Q3a9Ibnu0v9TM6MDaa4xvoJ
         ypKyZYLM1cNxIcLkiQrjUsBdXjKn4k4H71zNY9RIkwEbPGEUsc0U/JVHjqu+HlU/RqGm
         qd7s4GpqmzqL3mSZ1wHfWwRkymwslUxBk4tKyZOdX4xg+08m0NUimRiN1uwsYoUMC4B/
         vcBor8uTalBnNmfFU4UrCoervg2EujJ3q2Qhc/HXK491Qs/Gaz0MbDTxV2XBMl2wq+ND
         /z/IizZaUzwXHUFAFO/B47k+jupye/HGq7sRfKRxjnvgSeDVFyLzN8/G+7qyhypFNVjF
         NSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643551; x=1797248351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0idxpZhu32gNFqjm5gnug5yBXJuwU1V0X/ZKG83HgTk=;
        b=eOJsjrmZnqxalYL9WLdz9ftAF9/jdPgyyXwbBaAewZ5M8zjLr4EsZTOdcVRE6Qwaf/
         dv8pvmOd/uFmgPRixpci6HzEc5hfLe7/mWKa3s40lfNOFd+hUiuHhSP8uSYRX+XlxW7L
         DU3iySSOWPXUJ/VFI3lgwssGI9qIhEq4AUyvNoWyW0BVtdKK4nIu4Z0mqjrRefHt22Aa
         2PeowxDZbG8jw0PrnhFmq+92PQqSnFjqmY5GVOA+7gAEETyFeRXjnT3mR2hdMeXwGvaE
         bDZ81Z6BCzcEwfByjxouehmIL1HEMAIqXBhjfXD2YeGU+7EpFDHi27zvlbMj6REwbBOJ
         JiDQ==
X-Gm-Message-State: AB4q+uHuwhmsP/SP0Lka/JjPi7J3oEXg2crbPuiyJnKMYUqZ66/OMuNM
	PatUS7+9VanJW4ouUwlp3tVeal2+p7nqcZ5NLtbbee9Zahn8BNR4knPUIYeBYE5wme8y8JXmxdL
	V9HgU/seUeYLkvZZu0+cA5IbPgindixqWLdQOVnFKT8UcKaN3OGIxBBkRWA==
X-Gm-Gg: AZFdTZcTQOq+Gt49XtjBcMCSBMMra/vOuWfKF3A1KVFlaptYSRmkktg814YAGNYgU//
	NBioP4igJNhDl0h3GRFkfFH1L/Z5QazOLVZ0CWZxVH6W2+i5Rhe29Y2gpAENixsR1Q6TIdFTA3w
	nEYWuDA8dDykRkTL7pNPpoTMBM7ae9wZzSFwlegoz2EO5G9wntyp42nAjH3jsgMRxoJAJuEo8iN
	fxUi6XYbUdAls34xkc8SVfcpUKfVwH2gl/wSzuyjTXTrVc2XjhwjMopg52XQpCLnnVIz0v/dtgb
	B35Pd7klN33QR2wrs9I0d6dV9qHiLUuI1S/E26YpQQ0dotTMYhUT1rsn951A7umkttP60QWau3S
	4Jq+JQocCppmt2A+GtmrAJtPRvuXiN4Auj9EHrL+sUVMCFLGhK2xSywscyVQ6LScxMw+/qd9iIS
	ce30vJQCN8aajgqibnTKzJPGesbGkbVOlZBvcy0/+qD+w=
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr21240976f8f.18.1796643551154;
        Mon, 07 Dec 2026 03:39:11 -0800 (PST)
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr21240905f8f.18.1796643550723;
        Mon, 07 Dec 2026 03:39:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm23293142f8f.49.2026.12.07.03.39.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:39:10 -0800 (PST)
Message-ID: <a7cc9bd8-f7c1-4a7b-babd-ee11452f3916@redhat.com>
Date: Mon, 7 Dec 2026 12:39:07 +0100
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
Subject: Re: [PATCH net 1/2] tun: clear the socket file pointer on release to
 fix a struct file UAF
To: Juan Agustin Niccolini <juanagusnicco@gmail.com>,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, Simon Schippers <simon.schippers@tu-dortmund.de>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Dongli Zhang <dongli.zhang@oracle.com>, Yuchung Cheng <ycheng@google.com>,
 Al Viro <viro@ZenIV.linux.org.uk>,
 Stanislav Kinsbursky <skinsbursky@parallels.com>,
 Sridhar Samudrala <sri@us.ibm.com>, Arnd Bergmann <arnd@arndb.de>
References: <20261128174844.53113-1-juanagusnicco@gmail.com>
 <20261128174844.53113-2-juanagusnicco@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261128174844.53113-2-juanagusnicco@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/28/26 18:48, Juan Agustin Niccolini wrote:
> tun_chr_open() stores the file in the socket embedded in the tun_file,
> and nothing clears it when the file is released. A packet written to
> the fd is charged to that socket and keeps it alive, so the socket can
> outlive the file. For a packet that is still in the stack after
> close(), sk->sk_socket->file points to a freed struct file.
> 
> xt_owner, nft_meta, nfnetlink_log, nfnetlink_queue, nf_log_syslog and
> cls_flow follow that pointer to read file->f_cred, a use-after-free:
> 
>    BUG: KASAN: slab-use-after-free in __nfqnl_enqueue_packet+0x33d0/0x38c0
>    Read of size 8 at addr ff11000010d09930 by task tun_nfqueue_uaf/270
> 
> An unprivileged user can trigger this from a user and network
> namespace, by queueing the frames of a bridged tun device (IFF_TAP) to
> nfnetlink_queue with NFQA_CFG_F_UID_GID, closing the fd and requeueing
> a frame with NF_REPEAT. nfnetlink_queue reports the fsuid and fsgid it
> finds through f_cred, so once the freed memory has been reused for data
> the user controls, f_cred is an address of the user's choosing and the
> eight bytes stored there are returned: an arbitrary kernel memory read.
> 
> __tun_detach() used to clear the pointer. Commit 66d1b9263a37 ("tun:
> don't zeroize sock->file on detach") removed that in favour of
> sock_release(), which already skipped the tun socket by then and which
> tun no longer calls.
> 
> Fix this by clearing the pointer in tun_chr_close(), as
> __sock_release() does for other sockets. vhost-net also uses the
> pointer, but only while it holds a reference to the file.
> 
> Trees before v7.1 need the clear to be done under sk_callback_lock,
> which the netfilter readers still take there.
> 
> Fixes: 66d1b9263a37 ("tun: don't zeroize sock->file on detach")
> Cc: stable@vger.kernel.org # needs adjustments for <= 7.0
> Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
> ---
> Reproducer: github.com/AgusNicco/tun-tap-uaf/blob/main/tun_nfqueue_uaf.c
> 
> An exploit that uses this bug to read arbitrary kernel memory as an
> unprivileged user is available to the maintainers on request.
> 
> The patch was tested on mainline f4585067150b (same tun.c as net) with
> KASAN: the reproducer gets the report above on 100 of 100 runs as an
> unprivileged user, and on none of 20 with this patch. The github repo
> above also has the full KASAN report.
> 
> vhost-net also uses this pointer, so it was tested with this patch
> applied, using a tun device as the backend. Frames were sent in both
> directions, and the backend was then released in four ways: closing
> the tun fd first, closing the vhost fd first, detaching the backend,
> and exiting the process. All 180 runs passed, with no KASAN report or
> warning in the kernel log.
> 
> One side effect, in cls_flow: it checks sk->sk_socket->file and then
> loads it a second time to use it. With this patch a close() racing
> with the classifier can make it dereference NULL for a tun socket, as
> it already can for any other socket. The pending patch "net/sched:
> cls_flow: pin file with get_file_active before reading f_cred" removes
> the second load, so I left cls_flow alone.
Note that such patch has issues and was never re-posted. Please
coordinate with Tristan to have it re-submitted.

Thanks,

Paolo
