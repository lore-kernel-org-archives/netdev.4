Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776385;
	b=VRjthYaCtgtKn0viGf8GyNx7BiGyxn6Tkcnl6GW57YGDTtw9sloF6lsKL71+PWH1Tuqu
	 HjqXZIXy0mb3rn4lCRiv9kHFpeyyDE5cEU5K6c96DSLi6QN0/b2as4zm24PmVhoQf7tGq
	 pFXY0Pl94sBiO+qB14A6GVIKxhhbj+LT5IYCT1Beb13po3lLC4bARxCPTOMLQSPCgelhs
	 cev5EQpN4bJEDfKSIOopuBDBB57WYclTaBZhI0S2osL/YU9SxM7L0yEdZ9qgdpephWeox
	 ee6f2uE8fJR0QM1z398pgdEhOw19yxPWusIqa7MzcedftS73x2eA05QgQS7FtACCqOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:To:Cc:References:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
	b=SPuynWwVTcGjyVQkEs4vAS6Tu+iaA4g44lJEoPCqy4XIsI6MxI5OMlEMgbARXAPUna/y
	 RFbKLAQ60ZAD8Cv2el2/Gqij/pwXFwOMOeaMVaXLmBkiP9Go6FdC2jkiD1kqJFHm984IM
	 XIUVL9aUhqSifdiDz3nB1t+xScEivDuir/HwPM1nXxf/75LCDLKu/kV3CyVkx06bGQ3aJ
	 HDfOMjYOfwp0h5gY4JRUpjo8Y1xSpBXE45ZkdqLEV3uAK92rO0EyBl44S5vT6MhdOGjwU
	 7olnyIYoYIl6Qv+8cskIWZCt0BJXXpfLgmdryoV9vvjwwGJEA50f2wK6eTTCQxF6eNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lgRhlHEt;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B0606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 14:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=lgRhlHEt
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so34955455e9.3
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797776383; x=1798381183; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
        b=lgRhlHEtl0h8T+1ozTbZB6Lcdf399fWfBL2PAxcA+uhzQV9Xm3Xye8BSXwVx94cCRk
         44WrsnhCZ0dq+cJdS+XRf2V1sEqwANMpvXReLlOMncXYZSjxAlc7HlMjI2KFIloY60IT
         4E26kQMv/sX2hNLwdlDk5rn3kqDa+yuPNW33xsKjSeTMx3p0IIyw2p+LvvzvpgGOSJbs
         INZCsHfNAuamb/tCiKZFWkjK21J5A2hlNJ/38kBHPgukc/0HMwShFuC8jMOUeoUPNqFD
         OGNLiksofNQT3f7v6BeoNQvpXQ7NUAibAmQvXEQ3UVrQf/+XjxC2FwZ0kzXl5Wqi8SRq
         NRyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776383; x=1798381183;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BQ5z1Zh2aOxiXQa+IIdxUgjkQRs24Hb7puuULdTK11E=;
        b=oYbRqvRQnsjG5ZpGg+7O3Tz9zjVhpzca2+gqB2UQ/+J8G5Uwzgq6uac4mpVaV2oQwN
         Lz6JJ5qgiGLh8tjg04QIKLkuyBpJYbZQ+YUyNpMx939f8SLQJxCitAMxT0gNVpjbKy24
         nKrJGnzBJVlP6F6aouL/j0rbSkdBhsucfdN8qKsgyzXizcLKkoFM144/Hjd8X3kYpVwv
         mEEwniYu3qERLWFOvjHL/Ml0sxudBykxdYPRGo20fueTEypoBqt9d/S7zeOY4DlZCGd3
         u9os73YbLrsZqPuNXGtAT0jyouZfN0GqU/Tz/C2pU2/S4dRMIMY8+27mx9smpmPzw5e+
         W2pA==
X-Gm-Message-State: AB4q+uEraeZzwNnYhlY3UOlFjRQjBaqfx1QGnefIywxda9fSExLgioM7
	cFWjiME6VZ1n7wwsYRQ1t3cYuMueeAD1rmHTF1K3Aooh9BD/VDAusubPaViJAGQmeMs=
X-Gm-Gg: AZFdTZdj3yirDtHQsFcEW74+WNSxf88NuIqjkMJdK7/rNBGDaYJ9EdC0alQPqro9tYc
	cXBZF+vSAIl32HlBJbNbjIYyb5t2XVRgopodudBdJXr7sc3/qzmouNNnHgBueVEA0lAxoRgBZPN
	FQB5mfgLDwQ3ZYwOXmlOsfZfrig5C86/3ErYytRnioJvgygA3YRDREkXEtGUAK2sKpL079P3s89
	RUYYTNOnJB9bp0UYzOkFi4d2fi5+z+8C0q2p5XjEyzzbTTX7fnTcXKQIpYLb7CB/49GmPSANTQg
	LG90gdO20tFmFt1wI47esiGYEdTPJ7s67OanHLggzQcDrfPQgZskf7wqfY073ff0W9mynPGCkLy
	uIlDOijpfLuK70Ksh4rIPm77aNZ73DUQ9/fGCBNhEMbldOdSY/TR5CAt3WT4aePYO47FwKA3Av3
	JegHni0xyL337Le2/E0CJa05cXCg4LUOwQojmBWqGyHiYoXlWz+JfnpTvN0Zd3BSDbiHUNNelNa
	83/eWwxgmYRfmePMC/83ye11aAiM0/5j2zFXbNiVPFAR7TQiuTneWqDZKfWqzHsvx0N5fW6oyNr
	UZHV4U4AWDLOXppj77Vj8mbv9C8X42A7CWS6ZqcNRbDx2fEQG6IP43Mvr57iUuoGda+xGw+fIRI
	p44Jb
X-Received: by 2002:a05:600c:6612:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bdb28ca2fcmr71568485e9.22.1797776382273;
        Sun, 20 Dec 2026 06:19:42 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm116559895e9.14.2026.12.20.06.19.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 06:19:41 -0800 (PST)
Message-ID: <4ed5a4cb-e040-429f-b069-13a04133637a@blackwall.org>
Date: Sun, 20 Dec 2026 16:19:40 +0200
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
Subject: Re: [PATCH bpf-next 0/3] bpf: Fewer and shorter RCU waits for tcx and
 netkit
Content-Language: en-US, bg
To: valentin <valentin@devling.xyz>, Daniel Borkmann <daniel@iogearbox.net>,
 Alexei Starovoitov <ast@kernel.org>, bpf@vger.kernel.org
Cc: netdev@vger.kernel.org, Andrii Nakryiko <andrii@kernel.org>,
 Martin KaFai Lau <martin.lau@linux.dev>, Eduard Zingerman
 <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Willem de Bruijn <willemb@google.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>
References: <20261213215709.286145-1-valentin@devling.xyz>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261213215709.286145-1-valentin@devling.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13/12/2026 23:57, valentin wrote:
> From: Valentin D'Emmanuele <valentin@devling.xyz>
> 
> Detaching a tcx or netkit program from a live device waits for a normal
> RCU grace period under RTNL, and so does removing a device that has such
> programs, once per device and direction. On an 8-vCPU KVM guest, closing
> 1,000 tcx links takes 6.2 s, and removing 1,000 TUN devices with a tcx
> link each takes 6.6 s. Alexei asked whether tcx_entry_sync() and
> netkit_entry_sync() should use synchronize_net() [1].
> 
> Patch 1 does that, and can be applied alone. Under RTNL the waits become
> expedited: the 1,000 detaches take 15 ms and the removal 0.21 s, for one
> IPI per wait to each CPU that is not idle.
> 
> Patches 2 and 3 drop the wait from the removal, where nothing needs it:
> unregister_netdevice_many() already waits for readers for all its
> devices at once. This saves one expedited grace period, and its IPIs,
> for each device and direction that has programs; the TUN removal takes
> 0.18 s.
> 
> On a kernel with KASAN, lockdep and PROVE_RCU, the tc_links, tc_opts,
> tc_netkit, tc_redirect, tc_change_tail, netns_cookie and dst_clear tests
> of test_progs pass with the series, and nothing is reported when TUNs
> with tcx programs are removed under traffic, netkit pairs with links are
> removed, or a tc filter request holds clsact across the removal.
> 
> I wrote and tested this series with the help of an AI coding
> assistant, and reviewed it myself.
> 
> [1] https://lore.kernel.org/all/DMV63QDBPR8M.OQPRTU7QTUUC@gmail.com/
> 
> Valentin D'Emmanuele (3):
>    bpf: Use synchronize_net() in tcx_entry_sync() and netkit_entry_sync()
>    netkit: Do not wait for a grace period in netkit_release_all()
>    bpf, tcx: Do not wait for a grace period in tcx_uninstall()
> 
>   drivers/net/netkit.c | 7 +++++--
>   include/net/tcx.h    | 2 +-
>   kernel/bpf/tcx.c     | 9 ++++++++-
>   3 files changed, 14 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899

Somehow I missed these earlier, the patches look good to me.

For the set:
Reviewed-by: Nikolay Aleksandrov <razor@blackwall.org>

Thanks,
  Nik

