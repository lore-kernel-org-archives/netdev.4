Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667683;
	b=L6D1O4w0k062MBQJ/eqxIU1BkxhJTmufnSLC2qZU7w3vuNsFm7YbhKC30QBJe9FFj+x9
	 6u/blgZIZydTMxIQw57zQx3u6ULnLxqBHe5pquXwIJxpNk9BZtiioxRa5aN2fVT3apOaK
	 AApd7U2EewV+ckqBb2SjjSBamBfz3k15Xv9yT365rVSIL1sM/JQQGndcgpFkuUGhlmmc9
	 akJL6deuBq/N164+MOZW0BzdhWy29cCRIwKbeuDhFWiipQG6wbDLWQDidLnyKhZS1cK8X
	 tEZfhfCBerdmCJIQ1YmegPBSfXsIYbjbjKljidghSQ5+/NZ76GoQiEsz5G8OQnTCppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:From:
	 To:Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
	b=uVHhVUaFAJTtUcb/FYpm0lN6+ia5dczFLTDFqphh2onXjIoPp/Vna6W1XtfztByHwGQI
	 /tVZNrFwxbW6hQWLm5+GzaeUVPcZtgvJQqzXqmgUFJP7vd/SnUqhlLeAdR081zaltflOO
	 x9UlF4Ap+gLo8bG4b2PoLLpMQf9Phh7VWv8lJ2GZqShZ0vnm3B7Goe8Fhto05EQ/ICZQU
	 uzj0f08iFyh7Awonw7ATGUuQXs6ixgXFbG7KGSW08JlS2qMjDz5HE8uANoebyElWJV/j2
	 ncOcLTeV5dOgNIBVl/P8NmZE+W81hDiBSdzUuEmM1fXjQjhAZbH1BIax3t6ur7VDFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hv00eg2F;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D1D606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 08:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D1D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=hv00eg2F
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso1710575e9.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 00:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797667682; x=1798272482; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
        b=hv00eg2F7tKnw4FYJyljxX8SmzTOS022B6KQYD9enfbVq9QRG/ZnRJQF9qZ98F71E3
         Pu2Av+dCrV+1zHHnByxBo5KO1FFG/WsN/gcOMTzvsfxScV6meFGqDBwQKW9zm7O7H8HY
         J0WdBHlvkCwl1CG127BH8Ju0E+uI/mF/wbFkGCG9weKfT0f6GKwd+KHcIO3yPZnF9nxp
         a0vfOigq8b6s3mHmbxLhXZrLVIHrHr03Y6EHHOcEcNRUEu5RnH6DDI9kIOd/iXirollY
         aycMtaZ63dVaTtBV392+jTMCx7NnuKHBK5qw8BYoDafUtzdCy+nwLnhQE6mS+5Q5E7IG
         sJoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667682; x=1798272482;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LoGw4yPsmSasrjaEBwP3MNap1nHxcFI7Y2T72GfbI4U=;
        b=Y2cabIlG90FfX9aWYkpDEV5zO7LAXTjC2bvfsdMU1rJMcUiUHO3ef0qGpinGjhuHx/
         RrkyeJyYbykKufp0WmC4CHbI7A7DfKGQplpiIi4GSzgs4B2C+0ql4d1ilcPP5zddvRJG
         mrOdHMrBQOQO71v4itg7sYv9Jr8hy+aoTZiuDYx6G/77AG1AgEKh1KFxRVkSQq1zoCjY
         hEQWtOi0m4a1IwynkUQQL4YsTzWSpECoNuBu8KN+EFyX8ASKXKVGMqRaJ8kKR6zwtU2m
         Ug8CQvWbFu4BHpyJC039NV2AOmUT4si4xaFIacj9cySZRfjGH+08SCUMEWr6GWMVSeUI
         lmww==
X-Forwarded-Encrypted: i=1; AL+hErGziw0+h8NCoF34fZT0SPbw1HoHuPNuLSZPfljibu00do1Wn9C/ZanPC09YSw6kbNnnfDleBtA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG09EplDA5QDyUDoQwmsxnhxMqC40bGjRtSi8Vkn1ppP7syskSp
	PQQoaFI3xjLvEKwbGlz6Ut6j28f3bq94Umu/Zkd0QBS8wYvUiWWRTCXTaX7gtz1bi9E=
X-Gm-Gg: AZFdTZdCDX8OlGpDGt8tuXWDdHE2Rz5uRe2l3MPlYzek4GqUoIBfChJK8UhMEuC30H2
	KVcD9PQ/eM218DM5WjiDiSyZhA35VzHUjgen4UVkvXLnB8nOkUadJDcW81WpHP4xB1HFhIEj2HV
	H8rKDQVjRMz54vPyZcO/eWA8V9iXAe4XKMu616rn9vCFaMpJdoG/O5HzzNccOpIirPaaEoo0bCo
	4vsYzFWrMasw8yXq+gKAKMBM28VO8ADdKscesK26a/t2bdoEVHxA7fI15/QAoyTsux8UxOfo6zb
	tXp3gS10H2nHxPziyUAyEQt0KbS+rAX2Rw7ky1/sD7TOx4Es4AHEp6OGXPagGWK5NZYpcbY5AYf
	I7B5Y6DoZSEG+mC0gZNWppTVnnikVx7xuGn4KY+nOXG1zS57XCNq8/4qYdlFX42TVSPGNXW3t8s
	KPtdsCeFVp9RzDjhLmPKl5NS3R5uy8uDMnoH5O+xJHVZDilaTj5LGFfVZ/UY1RlEYQYQkOZ/IeU
	3VAYaqreVIlgB5u2hIxBVW0BWBU+a0OhGnaywYIbLV8q6JU42dFCFR1uyPfjIqke0wbrA0uEP4p
	dkFnIjA5WyobVjfMuVWpBHG4HnD2as+a7JaxcpgKvPADkTGB/YZVZs/EukcxgNEziEhw+zXcadE
	hq6N7BiGV4tijdJOpndpjsMz6fA==
X-Received: by 2002:a05:600c:8716:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bdb28d173fmr9788455e9.31.1797667681128;
        Sat, 19 Dec 2026 00:08:01 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45fa5sm2261060f8f.12.2026.12.19.00.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 00:08:00 -0800 (PST)
Message-ID: <b88ca22b-d534-4f49-98f8-5b4c8018b926@blackwall.org>
Date: Sat, 19 Dec 2026 10:07:59 +0200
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
Subject: Re: [PATCH bpf-next v3 00/12] bpf, xdp: multi-program XDP attachment
Content-Language: en-US, bg
From: Nikolay Aleksandrov <razor@blackwall.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Daniel Borkmann <daniel@iogearbox.net>,
 =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@kernel.org>,
 bpf@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Jesper Dangaard Brouer
 <hawk@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
References: <20261217134102.1002987-1-razor@blackwall.org>
 <87h5gb948d.fsf@toke.dk> <d3d161f5-7c89-4fc7-a3ef-13cfae7777ef@blackwall.org>
 <773ff81d-5181-4c3b-8e2b-a0ef81d5b603@iogearbox.net>
 <DNOIW6HT4TB2.DWSK4D5EEFRG@gmail.com>
 <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
In-Reply-To: <cc251f49-1955-4448-ba5f-a89f4e06e225@blackwall.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 19/12/2026 09:48, Nikolay Aleksandrov wrote:
> On 19/12/2026 09:15, Alexei Starovoitov wrote:
>> I cannot say that it's black and white,
>> but keeping XDP mprog consistent with tcx and netkit
>> does make sense.
>>
>> It forces each bpf prog to think of multi-prog setup.
>> At the same time XDP_PASS being 'pass to whoever is next
>> whether it's next prog or net stack, it's fine'.
>> Also makes sense.
>>
>> I'd like to hear more pros and cons here.
> 
> Well, there are a few more, but from my pov most important would be security -
> if XDP_PASS can mean either "deliver to the stack" or "run the next program", the program
> loses control over what happens to the packets it passes. Today XDP_PASS is final and
> guarantees that the packet reaches the stack. If it continued then any program attached
> after an ACL or DDoS filter can drop/redirect/modify the same packet. With explicit

err, here I meant the packets the filter would let through could be
dropped/redirected/modified unexpectedly, of course. A simple example - ACL that
only lets ssh pass could lock out people because of later programs

> next we don't have that ambiguity and the program decides which packets later programs
> may act on.
> 
> By the way the same ambiguity also breaks position independence - the same program
> would mean different things depending on what is attached after it and that changes
> every time programs are attached/detached/reordered. With XDP_NEXT, XDP_PASS keeps
> its meaning in any position (i.e. every ret code means the same regardless of program's
> position in the chain).
> 
> Cheers,
>   Nik
> 
> 
> 

