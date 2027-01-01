Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802396;
	b=2NZfLS4JuqJyur+DVJEoXrhKphhKEYwRMC/Q8t2YZiL3MOBe1S/ACwHwj4wnYFPYOgWn
	 QXDhSANBoWHZOgbXrZtnDLPC9n7KsVqkyFN0sCX0mBs1QskWj+hIK5ZmHjzvx/5fi1b5K
	 tOnLz77nItSjLxTJGtAh1w4jetGzqeMuBLn6W3sRnkVE7VBuAqjPOMpF5NWLu+tbJXLDn
	 GDBNv0tw+CgwYhONhhBfCdFFICr/rVNf/Hb/WXWmvuX1YJLnrDsyFPbNf/vCWLrO6fcCv
	 cY5afvnuJtAU8aJwtfbieSlg//joA1iEGFSJEzlyIphx3EWArWHypn9V35Q6XikgF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
	b=M/4obv+xW4Ax+7c5an+abcJXrV+R3USmCSe7O/SgYVOMhASPydSacOWR30TkQu5TU9TI
	 ccKC8Z7JExm8YSDmwL7qsSQJvDmsLfQbsfAospRvW/5GlbeiAJcOcKgvK9MJIcStoYSCd
	 wT6D+LAXxnG+7B1wbVSlROFUi4i8/UkhWFVeUi1RrRT3VyZDWJUhVCxyBI5nuiMnJDHGD
	 v/8eEQoBDwP+GL8f2JDsqasBsN4kjaHi5eX4jCTpSB+xgSE1ta9Q1lCi3mok2EwBvMrC2
	 9mKbkVXF6bB0EI3HDNh3l5e5Kv2GM82JWkmRG66M3AluIOo4mGsLlmIfOxJuZ2HVwWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA1B606A684
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 11:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA1B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso7213925e9.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 03:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798802394; x=1799407194; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=0HyEGN6DsgM9nOW9/wwBWsDDrVg689w5yTUq+JKTybVY7Dz2WgN/GFtAnjDJIcCq0I
         BvZjWClMEVwUJ59QNufL3krm9EpNuRmYznKl/lXLo8g3gLJDthtaYvIcWYtmAwDkvdlb
         OxtXWeOImNi9pjz3OI1D+LeEowkernbbq/xooXhmtIsb13Xv5Dmdc/3LBDta4oHcejg+
         1iIvbDv9Mkus+PKwx1i+PZpMP2CWZLi7cD6YlncDHTpW78G+zqaSGTS0x0Jqyak9QtW6
         Y2yKy8Va4sZwciItRBvQwFpF0etWfynzLdhyx+36KMgjBUdDzzHt0JpO2ZRC7+VqYbHi
         Vigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798802394; x=1799407194;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=crJGv1qMdm4/N/SlnkQmmiD9pDkTbiETpeJV3n6wm5qYNC3PbZ/rXIfQoz5KubiyM2
         ul67SiL9epteqqZwIOyh5kKDU0IkJPO83qwWMLfPDntQ3jsyiz9jA7lRosEwzn7Q1G+W
         JqOxSHc5YZ0nLEbEkENmgJ1fKzdIjuB94oYNg8mlBxJ3axTtvqn3RTMK2zfMs2GpfJfO
         RDG05lUSlc/jIu8J1LPxonqRQv9QC+rLvA3QSNuwVFa9g2B3YFfkA62jlkGU6FrCjrDT
         wNt9J0hRPWeDCIBbQ6x1qphIencbxs7XuvaEEdscAYzAr/IWhdZ7qN6ASdpm7/ltA7yO
         KqFQ==
X-Forwarded-Encrypted: i=1; AL+hErG0HoZvTvqtOufx2lBYqo5u0TmDNfMJ9z+Fi8PEM204GlRrA9WgO/3Y4l3cPRh61i3XPNSM+0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9WWhduN73UsGqTMRfj7U1NDWN4me1H61smei53ULxahUJLu0r
	aApcX88dNyogwUzjxO1mi/UmeQIR2OXF9Xf0sg+8/JjD10IRDkROsvg=
X-Gm-Gg: AZFdTZcOvSCnlRT2cEOOyHssCtWK/qUH7OFVT8yduo1/DmlMsFsYSek8k9JGlt/r0gS
	gkV/AJVbF0IRnSX1WuREe0gXIScNQycquQvR/hOajBeKEEbgswIez0tvgjbwuPLh9m2Jcb2C73b
	J6wlF5nHIu0n/fsybwE5QtRz6fmYcXoIliNCx5w4xIB5sdqOKp8MercrRwAkiI4/E9yTIBwkPcU
	K916xnrCD5aqYX8wqo/pK6iSihdEfLDYO1hzrJt3Y3puMqSUSUX770esrvENEEe1f67LvUOLhef
	3AyhsIuLWjTyG/9oaljH8deq4my00Cc1FrXd9f5KT2OWpPJWiqqtuePalec7DiHi7otboYqv/2x
	qEYDhFVXB5M1ln8FHBPWuxxPDwafd9m320rm77MBSacqF49Ut7v8Z61VE/SZppLGspAuy3KMjiG
	2hf45N+X6ON+5Wnr4G2yrs48X6yKrIiR6WQsxTdvipYz88uQMgRL7LDuHC8N6d31Qf6hrBngwpp
	DG9eMNZxA1IclvaxmrK2AX2chBnZS1fNcFJg05UpKlUGvSXEolwJcwtA+6aDuOgWUzMB19QBBSq
	gx869pw9J5x5C5Le
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr389301035e9.9.1798802394283;
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm986831075e9.11.2027.01.01.03.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: andrew@lunn.ch
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Fri, 01 Jan 2027 11:19:53 -0000
Message-ID: <179880239363.2013558.4570246737821182969@gmail.com>
In-Reply-To: <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 31, 2026 at 10:45:37PM +0100, Andrew Lunn wrote:
> > +	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
>
> Why cast to u32?

q_depth is a u16, while max_msg_size and buf_size are u32. The cast
makes both operands the same type as the result.

Mainline does not need it any more, but before v6.1 (d219d2a9a92e,
"overflow: Allow mixed type arguments") check_mul_overflow() rejected
operands of different types at build time. The driver goes back to
5.13, so the cast keeps the patch applicable to 5.15.y as is.

Thanks,
Tristan
