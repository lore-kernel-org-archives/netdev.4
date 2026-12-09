Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781266;
	b=urEK4w8laRAeuV88wbZ+xbNRvYKzRpt9KYHgq0Nrer5cO0SL7QdFG88QkMRGI3xCNzOo
	 9YQidVbG06YniFkY+8PN+6A+16GM+wRaarJ3bL9Wm4eTsoif0hBhOY/AEfQArXCOYjZGr
	 VUic+ZpMvbiLrinnbYrP/sh+gp+SWXYHdU7F5oVRcT7m4oaauvN5eXXady6KsOS+KFL6T
	 HdA5/S9H4aLzlXWCdN14BsXMBOoZr7Gx3s8538Sacf4bVPAmoudOam35W0AFzJyJJxfvz
	 jD5yyKwcJqdedjansKcdbjBAbZUH0k9OE8KpmMoWqovuCMM6Zk+Ok2Ep9p5y6tNKOMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rw8VTj2sGC4qnrESD/QjJL8pfwxtLxHFFtondD/A3+Y=;
	b=SAqeONj2zLLCz5uKvAvOHNVtXXqXriy7PNWVouZhIfXcaF3KH5euW7lv+iBPqD6qEhSI
	 SEn7/Q6ag1b/kHsVmQjWPDmu2sMG9r3vze1ck85T2GMDxrr+Ne1PcjE0mfUKd6+hfos7K
	 rTQVa0fBkuYuc/ygLEicXkkqgYgB2UqLzZ7mctG/zso8mSFY05l59IkooR/2+Tl/9Okxe
	 6dy9TufQCRv+C7MAS2GJPJei8hVGcXpdrlqy5o02eZSrYc1TnHzFzZU/p6NzmR9ZjQE0o
	 sjtn9q96hA4x+m0cCWSLC438HKlRp2m/ygDBm6SVLeQKQMGX7X/d8R0pQ60a/fGYfdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Z+5e6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43198606A336
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 01:54:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43198606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Z+5e6o
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so72351cf.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 17:54:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796781265; cv=none;
        d=google.com; s=arc-20260327;
        b=Xc9y9X0x5r9XfxLDE/7HCCOuoBgNvE/wll8yhqQ79fc//UKQkfdNZttgm/M6TyiClS
         DDn/g/hvL1pHNW/pupPW6D6dWcKH5Cm122QDevoOcUwu/+6LqL01vBKoxu+XKb9yS9TO
         Pve4yQDUUExCY9JetxPT8//IcTC36AYzHAGP9V6gxncXNwrkDtE3Xew40BuS5mhFGCRu
         Tl8XY9DNlMXPfFJExP0WnZSs5uwp1XRVOgMm4XVJUWoAxVPrvWDA5ZZ3yU1fW4xhj4Kk
         LsYemaK5b3zZ4O7EZnvsYF8gPFuIArZlHqY4MESfWH3BrN/mA6O7/Mu6mfoQ4x2y62Wq
         Qw6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rw8VTj2sGC4qnrESD/QjJL8pfwxtLxHFFtondD/A3+Y=;
        fh=yyuiszKvkY4f/62Sg1s2Z6uGCUDB31jcPsH/aKs9xYE=;
        b=OzaBs1ARNy2om+zjnZmvYM58dCiYSwBU61xEtEBrzpPS6Shzu9Vc8hV2gNV280moZQ
         Gqv7kcVC2zlREpof/QCbMuKIlQIY4Pum0jIwX2k60yeLT3BXzDH9TH4SbjIxoygZvlpq
         MTJBEgHQ+yCGGLD2N8SWHelA8SDmYb6mglbNYcGiq2JTBaHH/On/lwL3pE+VBT4C2vYv
         IGVv+o0bPbNe9i8q9LRMbPZTRWqL+HJHc7XbLKW3RwxzHV7j9BTarCP5aTM7D91PCm3/
         yoy1kYFLtX0VWhns+JjT536WiRooridygLap5hdijj3cmX+U20/wE5RZcMrYqV+IwphI
         gdkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781265; x=1797386065; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rw8VTj2sGC4qnrESD/QjJL8pfwxtLxHFFtondD/A3+Y=;
        b=R4Z+5e6oRAASJXAFyCPm5U14LesdTBlJ1f2FvGT81hqpSeBl9vJn4xNv+pm1tQriTt
         93xT06QrBGNUtRYwWj2WWGiKMeO7PIiurzaTTrAZ0mGFpfUSuHGX7rIcDYV8OTnMCSpR
         gAYULQ/jlMA8H5us6rcs/Po/eLKs+CqcBzYcWQchrkW4dHtmS8htBM4i9xsQw+0jxfk8
         DJXhJuVughv4Cmch8rtbmrIxfGYddUnWo2CtdBesD0/GVHu5/O6Qq4eFJN4CjrrA4h0C
         SCCItS4vQxONZ6LMP+jJBN5T/3k//BjIaQPSuPJwLeqFSW5R18J0a67jzsndV6XZJ9yl
         vzBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781265; x=1797386065;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rw8VTj2sGC4qnrESD/QjJL8pfwxtLxHFFtondD/A3+Y=;
        b=WUqoaDv8EIGUf7TTqR4iol7GfPyPUtYzZIlQqNiek3vtO9n+QWM8/eEv1gulyYfd9d
         yWdRvmgZbwHRCIxWlJaMy4oDshLIf/jEiPbrvbAA453itvZKbx3fuXacmqXcF/WaD0ir
         zDcUq0uh6dR2EEwsy4mdw0F2kcaame27E8hpQz/k/NSVEGm76bv5sHeSmTONg/QDYdna
         UrKFvQa/yl0UwgyQiffBI5vBQy+leLRfTdz/23JXx5PgGJpqeEEfee+148EkO37qoiCU
         CNHRWOouJxbCYuzC5lZ1MjRsfWXmbAwkud/gtiL5xElh/KxRXGGSYv3oKN/TCweGKPqD
         I9tQ==
X-Forwarded-Encrypted: i=1; AL+hErF8b/pudmB5dGIilqDDOICbcX3zleoKgJaA5fgrzXgc7CCDd2RVlMdHqDQXn+QWZqFJjDm2tmI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4HFYHk+6FeNHesateKu7VmEe5OhPJ/7cajdqSl+l/jhOla1rc
	N0HVOrZZsgmrXvToqWUvmxcFWjKhCxcaMg+0h1z96pW+v09r+t/Ov/yIBj76AWE8NYH0NR9ambi
	Cl5hBltPv6SL5n95Q7yB3uncRp2iAy7SfutiNTo4t
X-Gm-Gg: AZFdTZeurRCLI3+fDmaDKU+ASc3mJ8RaZulPZpSJQOO5sqY6GuBadF5rMd+tjnppNuo
	AufV7ZdQmf61K8rUEOEbNHYOeArHf2bnIZa+pzPEeSs0C+k53gg+U8OW/Rnk8DhLEwy5iO1T99x
	zPTNFwyOYVFlacTGvAdOMIM/zN63nh4TAZDiaWR7znX/07jfa1rKYt37CkVw3cMeAv8S/u3cHzV
	ogQT69GUwY4ThFos+enyKxOL5GEZ+FEiTbSw5M9MBmhlNXbvAbyEYushMSYAIG8rL9od7qNB/kE
	EPyTMqiw+HW+0jWPF83A6++BVyJZ5u/kNQwWN6t+M7AiWNWNuPw0HIv9ISIKwccrYy5c3koz/Hb
	iMh/lFWdmThEJ0SBcJHfL3vK/q/dXxRVbX2iezr92hA72x1rOilX+q4Rv3mdgUgIAS3+ZjkVVWW
	HnsjOTl1GFlCEm0Q==
X-Received: by 2002:a05:622a:ea0e:10b0:55e:36f0:c7bc with SMTP id
 d75a77b69052e-55e8071551fmr1542301cf.23.1796781264475; Tue, 08 Dec 2026
 17:54:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206062639.1384561-2-yuyanghuang@google.com> <179677606025.3148.10538818654870977374@kernel.org>
In-Reply-To: <179677606025.3148.10538818654870977374@kernel.org>
From: Yuyang Huang <yuyanghuang@google.com>
Date: Wed, 9 Dec 2026 10:53:47 +0900
X-Gm-Features: Aa3M54prRabyiZPUh-0giZYxOy6z18VlVGivmo3GJKWezJt2oHqyC68reo70Izk
Message-ID: <CADXeF1HkQc2Ug_sdAUTzJTkBkJ5naRYKDC3D7UUEFw+nre9Jeg@mail.gmail.com>
Subject: Re: [PATCH net-next 1/3] net: store the address length in struct netdev_hw_addr
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, aleksandr.loktionov@intel.com, andrew+netdev@lunn.ch, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	sdf.kernel@gmail.com, willemb@google.com, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 12:27:40AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Is this description accurate? The only allocator of struct netdev_hw_addr
> appears to be __hw_addr_create(), and it uses kzalloc():

This commit message is indeed wrong. I will fix the commit message if
I respin the series.
