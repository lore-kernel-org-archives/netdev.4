Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096571;
	b=SffzJ3reFQ0kH2CVQxvwaH0669BhQB7OheMabBLIKFMEGxd4jZ7eRNQTyOqD3X1zaPQs
	 dlxU+hqHHcUtxgZXFz93UblNH0oX0qkPIYyFYOcOVIuDEtNv0B3pTeBpf0ZHzTFQK3h3d
	 N0UxlfrG1N3vDyXg172cS0hBs1T3dCO/rdag/oR6WdJRLndKTvFsKeYtTPlw6QOK8FdT/
	 VpfByX3MsNGZ2tyDV+IM+708mDdaQ0JX5ZS1MbQeK1qIYltgM4yCrg4K4V++cZJht6/rY
	 UJlk11DJ7+EJwxpeUT+FWjI9/zOJgyLOl3CjQ2OO1xYxgGJ72nsHE4mJkiEPc5LCgXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
	b=h3W1CrKRDXmNKld4nuQY0n+eKeQfejzdU0rd6mxbK3j7TXH+x9JlCAMSXOZpCxij8aBh
	 uhVkieiHPei1fVpaL98v+gtkOxVhp/33svMmpVAomHNlpkUITHc/oTxAbiSH9+q3Y4zyB
	 Wq+TYFSOo36pmTQq/TaXaIriDn3oIO5FOnLqa5R+UtfeUGYSb0SvgGbI+OG2v1JypuWA1
	 2uwx09gkVqfmn9ZOmBxKhZ3qPSNwmsGzFSgRMU8bXPbSFeWzMgIyQa6RoBbUeM59VvK71
	 tIcRWMRVYnE+wJlct2riynTF9kwUqrNBrVudeUYPpueNOr26QXPuGas8EYDzJpIu1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9c6IxZW;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19321606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19321606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9c6IxZW
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so810404e0c.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096570; x=1797701370; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
        b=B9c6IxZWVzLvb9GsaDglAanv0JiaO5N1p23btYhSOhP1pg7mMqm3Ys4Qa/DWTv07/k
         psPh4I+IgqWzq3NrhB8b9GtbuwEoobQXWcpY71le9VqAGdb4H3l+g9B4Nxy1rq1Ngptm
         65pRWtWOlJ+hMmQlFTkOeNNQu6HQ/eY+lSJveeBkn/9ZCbZCwtGBOtflo558Nhdug7BC
         CF3ClyuML3fzLjhX6qeqZnkAbF5N76WarFMtwbS/wApD8AQbDngPgq0AFyOukGDn9nG8
         ptaRVgpVWrlJFsdH55rfND9F9He8EXOXsdlE0bYI/NYJIEK3CdQt8dI0JEFdHIaMtVHr
         igHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096570; x=1797701370;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6jgq8qrXfpUAgONgO0E1bLEz+5Afi87TcY1+v+wwY=;
        b=Gkhe8Ba98KMejzgeM/krBg3LHvxhDZJB7Pmggwtf0sGca7ooJnCgrjy+jilCu2COvN
         yWKlpdGVg+wVysfRqY1OwXC9IZsceLLU1EzSG4N1WhXvscI/i+vUWAOtB0CBA/nFjwI3
         AycoTCzZ0ob9EXoRab978z47wJ/ru6LMFnFsfMsyAcsodo7q4MaYochqeD/NwIXunHfd
         knaKN3kx4tV6xohwL+dVDnSu+E6aOxQov0pr1DSPB817sZDgAF7A99aYyE3fqk0jubol
         fRuoy13oSfS+4yGcN/RHYrGqxU18CxsYaRWZELxTlYLBJPcyGNTEZTKFDJemygKbJ2JV
         XS/A==
X-Forwarded-Encrypted: i=1; AL+hErGFCnYe6CRJviqFbBqkM4YCqD/IEpuxxoqYW2Mc9VWsHvFNZ9gHKxkFctPpw1c/+CI59TDxVec=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlK+A/9AfQv4HfN+ZbuMxu+cOgPiiWC+T1FwOCEey+3i3TAXzc
	N+K6tXj6TQMLR9mnXQ2tSuJiHKGU9DdufB7ZbaGMrXdKohDKohqjl2T6
X-Gm-Gg: AZFdTZftwI6PO1+nQ9Tonf2Zsy8Zd1HkN+ao3mFusU+36mehGPW4l2J7MLiq60Zd04d
	05oUMS3em5qUotJvP7dd8FMPxBswgPaF+RtlTyxWM/Z2IcqxiBtn46T6D7xaYYQHrYBZ7B9DNeI
	vQeTQ/ql5t12mIuwIH5EO8QZo+HVg9FMrXu43J+DhqNXtuQyaKVmeLY+yiSdgVoXve+DRDnNqA8
	6t+OL833AMkTZo9YU9RDsJy2GPHoH4OVxhfot/5hm8JkNMrv9SToH486FryLWOVcim0ZQwOA9VT
	wflW1xXoGq13PguF3v7BuNAOMYk2DSJAyyRG99w2w1u/UdaFR4cvsanHe3dRoPNwhE7SWHKqk7t
	c9zGbIstnefzwuURm+Wg+MRIGBkpDPR4xz3rzYs4sr+QEu1S1A5UygYj8WDLFRHCrheh1Gm9u+1
	xezfs7KmqGqyiR2Ojal+olo8GtSVwbc6CdCkaI99pw7p+fNB8sfOVj76O2Emt5rdHjsT8h/7jlP
	FdyuavhZ/mbx+B6iFyC+Fb/8AtHfDV8CdlpqGwi4J5PuCwU4GyTaB7BXvQ0sccduRJauzSKsvgy
	BJl83JhyrIrTy09h+Dx30Z62f75Y93ooDLABJr3x6KoMXQUiOlFFl77dnbvT5fMpZtaFFIZxSf8
	UDjriFVGLaNYR5m7UCck9xqah743SNcUvzA==
X-Received: by 2002:a05:6102:5490:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7db8dcda418mr1564733137.1.1797096569811;
        Sat, 12 Dec 2026 09:29:29 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db91ad0659sm291924137.5.2026.12.12.09.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:29:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 09:29:25 -0800
Message-Id: <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-3-razor@blackwall.org> <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com> <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org> <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 05:05 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> The series conflicts textually with Jakub's XDP propagate changes in net-next
> (63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
> bpf-next will only see those commits after 7.5-rc1. I can rebase after rc1, or
> the conflict can be resolved at merge time (to resolve: take net-next's side
> and replace the static dev_xdp_install signature after dev_xdp_prog_id with
> the 2 line int dev_xdp_validate signature from this set).

after rc1 would mean that it will go into another merge window.
Explain the conflict? If it's minor and we get netdev acks,
we can carry it in bpf-next and ask Linus to resolve it during merge
window.
