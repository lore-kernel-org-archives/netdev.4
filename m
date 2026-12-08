Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720060;
	b=2WI8hhglRNrLQSBBjplTZRHV+9unUQEffz/Y8d1ZgAOVRfvG8RkDJ3FlTP14iF2DLWZV
	 s9GXi/TQBKOL5ElDMT3J5pPmtHV+P1T8stVYh2SBTr5/UwuhPkQNG1KznIklsufaV4YyZ
	 WWHu6ZiXoxE7OhzFtYI4ftZHIbxd3WWdcXhyCnLnuFreCg2idKMfGEoA4C0ed1dqBo1qa
	 SM+EZ7etZj6MfT++kdrXD+H/xbw46xWXXM39eq6xwAwt7pzTw3iRsaMJNY9pKpni2Ub3/
	 STPJdDaFgTiw+nffJdN6CpPs/f6bliEXPKyhKIZRBksFEXNvX79xuT6rrAnKNKSlweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720060;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
	b=Ieu9ot2klKgENq8bM5OTMaHoLiDoMpNSRYyWAX6qCyoIhLCJz39mxEUcxLYMShJl4GPN
	 6xsz8Hfcn0J7pnpWZicKlzl/pBUlCLrKrgWNhtrAP/X1ymIh31H9KG/0KfyFV1XLORg+v
	 UIwBcelWiRPXeoDQoVESBT3m6uYZLbcv0tqxbmdHcYeILAEONT/46jsnCwPeDAjHAzqBK
	 XFW1xtJjcuFmeF+5n1etoqkwk6HIE5NoEMg8bKRLtQjXx7WllO/X/VtkuMtrkcbCuMwzQ
	 jneNSxNlTT16KhkYnpMtPsXDhP5WA8XsJqp6yjGWIfK+Yn90IEr4nArviya+l8oq9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Fw/6HFaq";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T33cCpSO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E6E1606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 08:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E6E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fw/6HFaq;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T33cCpSO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796720060;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
	b=Fw/6HFaq7/TS6Yhk+d2APmCbAorwva3+PFr2N/nyPEeGVu50sb1ukyrP72zJRpA/NKM89B
	OV5zlUFlYixblprluTyAxq7KQ5YrLJgbGlM1dDco+GWAP3LlBfuouyAR8ENQ3RZW0PNk0s
	20rk348Z3U79CQr6jUlSGJkqO9YtNRw=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-594-_93kdkJ9PVmqKEcogKmOIQ-1; Tue, 8 Dec 2026 08:54:17 +0000
X-MC-Unique: _93kdkJ9PVmqKEcogKmOIQ-1
X-Mimecast-MFC-AGG-ID: _93kdkJ9PVmqKEcogKmOIQ_1796720056
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so498187f8f.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 00:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796720056; x=1797324856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
        b=T33cCpSOw9DWguIhd5N+vKfMCQPVry944B/8ULL+k+Zzyy2r9ogdMWnukdD/A9gJxI
         /TX1371i6SnHB2gjUh96qcMlyX1pNplt5YftTSBdNp/Xcm+61tbWt4v/6qAlg2U0rMb5
         Ppv7GueRc5i8aTmXMzeTG0g98h0oIL4tZe/euiLp17gNt+Sp/ND9iiyvdGMtVhmSxedI
         nXRHmC+9R3d2BEds0kbmYFQsuIb09xcjeNtgkRZ6n5fOK/vwuw6PjjgpzRU+c8oekboR
         4lIO1zzzMD90CML0N1QWI4DaO2XphmNsXcO8Jz7Nn6dVJONQWF3DhZo+4D3sTv44Fqox
         i0gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720056; x=1797324856;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5MHLLZdrCzQM+xJ2+DUxIJYbrGNrbCLVacJVKeIt2g=;
        b=R9ez8wXNrU0PZrEqdfxuuhRSCAAQufKdFGEfeYViIJ5s6DpVQNp+1SdvhmtsVZWMAF
         7qWm0STKV0zWcR1dOWT+/2ZRmDxao7LaNrI/8MYweepC4uyxSx8Ab93xM3xlbQZC+MfA
         HKq69YCitt+2Sd3NGK22qs28n4z8g3iQ/GRLCnkyl+ySiSq1iqVetSyD8z3cyMPLn+d9
         mBZGUoJ4LYTSs0UfD3gGbC0fJjKj/rwXOE8eJMc7v7iDzLMXJVHT6dx8qi1titQ+RL0y
         oPxUetWE+0MNbYgb4yoa0F6xhiN0yN/Nh7rOi6hlvzK29K5r8hv0yIMpFSNgAh9uEgrM
         unAg==
X-Forwarded-Encrypted: i=1; AL+hErFJ9j1NrzURQX9U0XqbEclpG8xwL6l1JzdixNFp98v22ro6U4MxVDBaUdCj6kfS3Zp6KinrgU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq76pv0CLhriQkClRXoazL9wu3CV+YjBn7Phha2spCv2FtRMxd
	UkRBUJTHw5vKJPt81pEsVWlz0aSz0Wrnyy0xoSHCyhwJnmThococrSLtKPVMjhlFA5VeoijSCZM
	1a2cVqvJnPOqeAATyKhlKYsq+4mhxlSd0iftinl9u2vA28ds/5h1VD8Ku7A==
X-Gm-Gg: AZFdTZfigH6PSiElG4DTQEUdsl/3RK+xDZmKyfc4fSu6vcHloHl11Yx83AWSVSPcuki
	wDKm3j2t8PYOcgFZLkmQ1cNl1P7LpNk3IfwtlJObN2aFePi+66c4ly4FpvYUxzM4FBeS/wdbcrr
	5+xlNXzbBaUtWec+awVpl7NWPiES192bqRUI0K02mDDwlTUHBTKbuP465eUGCfCex3ZP9QVlC6I
	/dx/kYOs37fsC+v5avTqqwQYxaKqA3rMbyH88vfrALbYJ0y4bHX/zWs2qr59iI8ohvBBniO+vV3
	jfD4QaWZKmF4qLKWbu9NYlb9TK18MP5stD5eDBEp1bNXTtuA66UxX2FJlr5YCpNs/lcVuYKvwVY
	X4WYy4W844uyJKDB9Y4e2NIoZa8EAO4ATdJ2NMnnRzSeuXhF4SvRL0IZEnzdmnG4MkRbPlYKpNG
	888FTUivgF/IlXI98ryKZ0xtlIoVxXt6dfAPR3MjD3hp0=
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr23320366f8f.35.1796720055992;
        Tue, 08 Dec 2026 00:54:15 -0800 (PST)
X-Received: by 2002:adf:e189:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4d1e9b209d0mr23320325f8f.35.1796720055526;
        Tue, 08 Dec 2026 00:54:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm23787940f8f.1.2026.12.08.00.54.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:54:14 -0800 (PST)
Message-ID: <5ceb8851-e599-4e7c-90e9-beca3dbe975d@redhat.com>
Date: Tue, 8 Dec 2026 09:54:13 +0100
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
Subject: Re: [PATCH net v2] phonet: do not autobind a socket to port 0
To: Andrey Misiurov <amisiurov@cloudlinux.com>,
 =?UTF-8?Q?R=C3=A9mi_Denis-Courmont?= <remi@remlab.net>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?R=C3=A9mi_Denis-Courmont?=
 <courmisch@gmail.com>
References: <20261119122127.1708071-1-amisiurov@cloudlinux.com>
 <20261201064121.2113989-1-amisiurov@cloudlinux.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261201064121.2113989-1-amisiurov@cloudlinux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/1/26 07:40, Andrey Misiurov wrote:
> pn_sock_get_port() walks the local port range to pick a free port for an
> autobinding socket. net.phonet.local_port_range may start at 0 because the
> sysctl lower bound is 0, so the very first candidate can be port 0.
> 
> For port 0 pn_find_sock_by_sa() falls back to matching by resource and
> usually returns NULL, so port 0 is accepted. The socket then gets
> pn->sobject = pn_object(0, 0) == 0 and is hashed into bucket 0. The next
> lookup that walks bucket 0 -- another autobind, the same socket's next
> sendmsg, or an incoming packet to an object whose low nibble is 0 -- hits
> BUG_ON(!pn->sobject) in pn_find_sock_by_sa():
> 
>    kernel BUG at net/phonet/socket.c:77!
>    Oops: invalid opcode: 0000 [#1] PREEMPT SMP KASAN
>    CPU: 1 PID: 6883 Comm: phonet_bug
>    RIP: 0010:pn_find_sock_by_sa+0x3a9/0x590 [phonet]
>    Call Trace:
>     pn_sock_get_port+0x1da/0x4b0 [phonet]
>     pn_socket_bind+0x312/0x580 [phonet]
>     pn_socket_autobind+0xaf/0x160 [phonet]
>     pn_socket_sendmsg+0x4b/0xe0 [phonet]
>     __sock_sendmsg+0x1ab/0x200
>     __sys_sendto+0x1eb/0x300
>     __x64_sys_sendto+0xe8/0x1d0
>     do_syscall_64+0x102/0x2d0
>     entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> It is deterministic once net.phonet.local_port_range is configured to
> include port 0. Skip port 0 when searching for a free port; 0 is reserved
> for the unbound state and must never be handed out.
> 
> Fixes: 87ab4e20b445 ("Phonet: proc interface for port range")
> Acked-by: Rémi Denis-Courmont <courmisch@gmail.com>
> Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Applied to net-next, thanks!

Paolo
