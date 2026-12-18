Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=m7BwnPLxTVu/XovOuPM1CKYM3eeMHE0nnn4t8EV3uo7xzPteaZcP4I3isOkKNDj7NSXl
	 b1OmEmfGxfPjvNLoA3tYIA//KdZxpXhJslR2OG/1YnsWErftw/63cJcyqP6sNoxLC+9to
	 /MCSiA8dkyIO3YT2bPYKDEYSqXSlb1oTBR32E1xfHSp61SZ0cKSVJYj4NqGJ5AgzGovRD
	 1mYVEpC7IkR/6NRGh5QN4Rrgn0wmCOc0juc75UIZ2cTEIAizTpRhxFiw9LxSmj4OsKoLL
	 Iq+LPW1q3v62gDcjP9BB6WfDud89JvKuby+OujdR2iZUBptf+1t4SCouhYFX/+vK+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=oqaQ1GAtYx0NaRpAp773qde12ELFXV+WvQwSWpnyeokwNMRtSGFrxu4RDQVSjzEOVY03
	 hw5Azb1PmPnHk6oYNsR1KWDtJshcvsz93Ji9gWJWDPDAJy6piYo6PUA+j5vWv5QDnbG6h
	 ZxsuiLbIb/oNo+W6ctGj5k4j8g9Y85w4BFX3Ce04FUXpk1HDYK5dQ8V7y8lgVSg23f/66
	 Hsz6bdXfq3BdAvFPcI7cgGylnvqISEIUEQPJsSrfoVdlUoJY180n+3sEfWXm2BUcHAfI8
	 22Lgl4wH/dIEt9VhoRbgP1btdJ4QLhvJZ0Uy4Cq/MYEhBjBOAKkqmajbDKOjNSTUSvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8369B606A331
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8369B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c50aaad19fbso283070366b.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=14x3JycsTk45st7os8ZIxrXQDcaK1v3cOucObaCd2mqswnFEQx8xiFIRIA59I/KDrc
         q2Ei5/22N20aWIaO6OJC1R1pUWikUO0i0ALqlilmTqtbHiVN1DcGAxjpQdOoywajbaUu
         pBkrJq/9wL5nNbgduzOeaeqdJH2qJytPRE7T+kawXfZyFcxYv2oO6yadRktlExhGGiTD
         w2bSQo97l4EyxpY8P2u0UAWveS+A50PwpSZ2pNr4YTc93rZwwzzKGWuRgn83k5LKIy2u
         8EVL7F6xi+ZXxLwU0lRkTsc5LTuF0yxZq+8ZBAGUB7SUrSjFAZlDKGBkmHUddJxzQ+yE
         0mnQ==
X-Forwarded-Encrypted: i=1; AL+hErFJL8a/wCaqhzQlNUX1lcDcpgmoZgsPqR3Puy7m/JmgWxuBnbOgN/jpGFILeJTNQUNInGxUAEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOJOypGFOqvDUmEU5fXiJWAjgffN4/8CIK9aiuvDFxTXwKNO7x
	mPEMYY2MQx3Kxfsji09QbsSDd4wNhKuUi0ng9NDWUvN/kVLQEyuL9bVmiFaDNVfXZMmQut8WDwa
	rHE1KVgc=
X-Gm-Gg: AZFdTZd9i0M9/A2ZIPkkruw3s9dVemegycud3Yv/gCivEu/3ov0JZrYqrEDaA/BI6J3
	9++e4wzM4I2MUdlpbji7S6MsqxMLt3g3PFC2Hg3Yn0oi9ymghEy8Zao8WzKlkN2tJM7R40TAFyT
	2XjAbeiJbwnqlyCOhh/kOi23n+U9I3tMXQHfUPNFM4M2mmbPJwypdAqJIOImhaquejZvixr8mTc
	ir7A0F/OMGKWbTvs8DuKVn/s/xXKjywKkpdHGr/LB5e2mtJu0LvWHeJcZ4bKudpr2A4seGsjBnQ
	6dlHhdQBhoZP06sJ32vtksrRi06uwwJwtDnFq52yUJhRy6u02s6AhyFvZofekg26menAHkc4CPi
	iKEDCTNMp7qw+zUHAitGfKFKq6qOqq6MVF6FwWm26jU/t5MdrKd1A/P3Ctnk7c6Anz6yh7XeveJ
	0UPEWsnXGiNYKssNKwaaxPLlRVUERtoYWAjOelAvEnBd8RjVD/lNE5Rw6287hWgzu/OSX/9O1EZ
	E1JMK8g3ivHAOLtwYCCdTBDYLKNLhNCR0alhkELqIAOU3S4lzwD/1S1XwaTtegBd2i4H36VvtiA
	tqRlPL6flJmbyoP2m/lM+sHEl+p9DbkOADCw7gXb/z1Rfi9Q7j3xlnhAQ7ikEc+QJK5q4uFsNxR
	NZmsvWrdeFxXUF4vJ2NKCl9sZ
X-Received: by 2002:a17:907:b40e:b0:c56:4e60:6165 with SMTP id a640c23a62f3a-c56bf43f352mr295259866b.1.1797629074946;
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com. [209.85.218.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm290160266b.25.2026.12.18.13.24.34
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552e47aa3so341258466b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:24:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnwmUxburE7JxiR4yCYmjqNEElPOX9xFjhRBna6DW6XnMfDQu6N7d6YlnvjQ3WeDcrqvk9t58=@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
