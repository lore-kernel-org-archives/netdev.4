Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580674;
	b=hJfa+9gvb7LMzP926RsvTZnrDzTBI+PfvMkBapVUujvKapaFYXSglJNIQ/oo3f1yC4CD
	 cf4TbGK4Vo2ZrFNPPOjjjQImGhBsczQK34yhd7JZr/b9u73xwVetfuR5yBZA5E2rhyPae
	 Kpia8rQ/TDAgzG+qa3rHKrpASLXrHB0qo1GKv7KI61zbioGECrDyN8WblNMB1/0eOWpiQ
	 aNKT8j7Ipls4o8AZnnvondel8Sfb9JmddseW5J2wN4zT170hOJJMb+8BfONo87G/FhkyI
	 pSIYSaUj03CH1qkkJmE6ovqLk2QN3RXG+FiZKfDJj/ZIf8oD3Ldg1Rm7Fn4QMQew1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
	b=ucsCrJX00yNnC2GwF5JCJkNEtgd4I4rS3GYZLvTHifta25vgzQuEixML3AUSVBXbhhcQ
	 ZJcND+HbCUncg7WaGiYCpGdrrmNDsWXRub8a8y8WSiKx5uGip+YQHaz5zjzscJ8TjmenW
	 YSIDODXeWwwp2OkzShD3kwVxAcVi44xy68n4wEZBkYgzm2BkvBnNfsAPfOjea5loKTT/Y
	 8SxdLfscvG1etvNBw5fAJ6j3aRVFXH+l14SeMMFKfb4i2BE1VcURucK2744W4ZjO8H4BH
	 Uxamrb6d1OL1o6Sc3Hz+fBsgRX0lu6bYOhbxrE7VCPYL9vlQ/RLnohpghrABPVkSNFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38356606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 21:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38356606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eSYQf9Jw
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso13086564c88.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798580672; x=1799185472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=eSYQf9Jwpm77IAcYvOaYyukROXPsHLYwo3OkwtlPOatYu1ojtU6PjeEqkS2MoLNdvc
         oP+N/WvGDBvAksCjJfJGQ31vDZpA8xsOoZG1YkdDQrNS+/TMl4yIbz4IqkZoyXoUe5kr
         Gr43gX3IwrUG6hrjaWsxzPqvu6+zrF3CrsFDwn1hhFPEMarAHX8KlKrlCzh3HBOA2Y8o
         nWp1Ap3TxPbNoGaPCOz/uxF0AeVpyuEeyPdp++8le1XR3eEzVVijhe5k6C1fvI6xU0z+
         I3wQnN3V/H8BlZBrtDmJSQejnboe2NTwUMCECSw5R5SWov48SorbhC5ciShtnn3x2kyi
         MAcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580672; x=1799185472;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y3EviZE6KMCvFMEggB8JHRKTEMxym8pl8ZXZsMZF+OE=;
        b=ThbBJrSn9gEUfuOfOGQzlbUPLTta9e3VeM9wr6JNATFpObsdex7jEDDaI7IIz8DMoX
         y+ro1FRMzSenmU7tAEHExtpOlbGJqoU3vgevfjHqk/UpqJMgfW+A20SWq6f6oXXg/nrJ
         vihmlHbUAOTvdKmXTcn/+hW6b61MOwd9sfW2KKIMtIUJ6cyrdXV5/TLjjE9tSz4YPXGS
         WzydyiCngiKag5lxR7cgvQdyeaNolvzT0vvVGG1uLF8B7kdQXFRy50mz3I3qjvKpVlY4
         Zbl63M5KL8oh0WDvGkzN2Ra/m9y8oNz11RNZtds/l+UXgb0EPjDptTJ683yAoMOt+meE
         YD5w==
X-Forwarded-Encrypted: i=1; AL+hErF0J08BmdrpmONJ/f3nmaAqunPnBLTeVdQaHLdSBoEH3/n5CzRTyKE+jLHdbQcWtEUZiOFtpWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUjUGwDvntGEWjCBBzsafpvC9Cyf/p7bWiDm3U12e6KZ+9fW/Q
	/v+FSxFI+H1X5xch9GAC5riKF0GWBbS+TztIZAw0VmnbRhUJ9khBImnNk5KgVm06jLQ=
X-Gm-Gg: AZFdTZdPgR3QWarkQWaK/8FpK0Yga36cQDkfEe7Qkfugwj91E5dgjuklVASiwsqhWkJ
	QabxQaLS7difKsDvq30ho/FFKaUQDwb43EOizm3ougqZfnibF6fTvhxmJqp4/8hQSiDYbBuYgeJ
	DSSydcCanDkVBAaltHj/HcbQci43cOG86Fw93caKeq+2dTda6GfHf49vqtPRMaBrl/H3KBMxHYM
	wo5rrQvk28JLsk7L97K/vwCF5P0Bc6c5K1dNb8kXXLPZ1S4uQbgu2BOnUG7ecoUuOnkOF1lR2IF
	F5tFPqZiwetguHndqUmX4vf3h4hmPJGWPQbvCMZ7LRr5ECDzrU8LYpZNRkhJD64cPqQPT4w+3CQ
	Aeytjss3kC5QKuk70+m54LOm+SF2cEkmSTev1ilHcaza+yb3KtddP79dA/n6qLz7lXRD4wigANl
	IUXt0JxtyRBmfFKipc/iB3P4qN0gF4PJxa2cqhfewTkvAz479Dr8Zb7hkIUYRznB4tnKgKEQwJw
	ml0qrkQXxQj+UFcPrvnk8mlxhRfquhiQcoWVg7wZGqaYKBnBATZlK/a2dSwIisD0SeuTtCYiGi4
	0Kclzi7IG+xPi36HdscR34j6y8DD6sFEqlkAUVxXEFxi0SQU25oltngSL38wR1a9VC+eXyok49d
	xnBOZUxNLWTotONMWOm02ylxkMZCXiVSxs6kkpt086EVJDuSeyTk1wfTYY/uVMLMrZpaae/jthw
	==
X-Received: by 2002:a05:701a:cb91:20b0:1bb:388e:31be with SMTP id a92af1059eb24-1c9b669b4dcmr23136929c88.7.1798580672231;
        Tue, 29 Dec 2026 13:44:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm90841462c88.12.2026.12.29.13.44.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 13:44:31 -0800 (PST)
Message-ID: <837d65eb-a93b-4a34-9d48-818909a496d6@kernel.dk>
Date: Tue, 29 Dec 2026 14:44:30 -0700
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
Subject: Re: [syzbot] [io-uring?] general protection fault in sock_from_file
 (2)
To: syzbot <syzbot+55a5a97d1dfcca64c9d9@syzkaller.appspotmail.com>,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 io-uring@vger.kernel.org, kuba@kernel.org, kuniyu@google.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 syzkaller-bugs@googlegroups.com, willemb@google.com
References: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6b3423bc.00b9346b.be1cf.076b.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 2:18 PM, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    7fb701e686ca Add linux-next specific files for 20261229
> git tree:       linux-next
> console+strace: https://syzkaller.appspot.com/x/log.txt?x=15c298f3580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=63a20815b6d17cb3
> dashboard link: https://syzkaller.appspot.com/bug?extid=55a5a97d1dfcca64c9d9
> compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
> syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=16fb2f83580000
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=1319585b580000
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/d43eb1c3332b/disk-7fb701e6.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/7316fc74252e/vmlinux-7fb701e6.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/cad9938f4918/bzImage-7fb701e6.xz
> 
> The issue was bisected by AI to:
> 
> commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab
> Author: Jens Axboe <axboe@kernel.dk>
> Date:   Tue Dec 22 20:06:10 2026 +0000
> 
>     io_uring/net: pass on the wakeup when a polled accept fails

This should fix it:


diff --git a/io_uring/net.c b/io_uring/net.c
index f154fb18b36f..e3115ff462af 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1777,6 +1777,8 @@ void io_accept_fail(struct io_kiocb *req)
 	struct poll_table_struct pt = { ._key = EPOLLIN };
 	struct socket *sock;
 
+	if (!req->file)
+		return;
 	if (!(req->flags & REQ_F_POLLED))
 		return;
 	sock = sock_from_file(req->file);

-- 
Jens Axboe
