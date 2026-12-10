Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923269;
	b=iXiFsVlQoWcMl0t5/iyoR9EXoCSNPJux6sy+34lQu6GRpWun1Tg7UpiqkazMJDDgOMnN
	 uPxJ1i3W7TiOMAOVKXeYP/t+n1Pg09Cr52EvVhSJnlLn3sXrlpM6eQLxbUNeUMp0rqAPy
	 8sOZroqynGAKuGa7enlgNUw7edFO42X1NAMYHiuFmpjeO7KcL4OzFJEWBYgYHKrxkVCce
	 uUfEqc2uB54wl84IdWn5+QmcjyoEbEdIoQczFKHQk44AlafeKZcN/VN9ygfx17/kvohLL
	 VQUAFEEO7aw5GciWxXI8I0b5punS4wY7foikN/xf9bUWwgxLGs4JDBWJZDc+0QfpIJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
	b=f8TjSB7/k1sgarTHsTJ7VmkFmOMCcRcsOAMaSyVzSi7ZsBbwBdtQdXxO/9umyu/XOuq1
	 0W4FRNRYVXSX4emdxPStJbvuA6q9SNB55vKJCc/aFOrOYacvpj6aSouPze0d9a2+RqnDl
	 YRFqG9wvgrkun2wpG78nbzKTD6pS24fTVDEm3Z5e9yAsXi153Zgy2T/AopWQgjqMzUgp+
	 lqmq7Zaml98MMuIZcvTXhDkY0VSIfqZbFlfIkVpigChLYckiUC4LgwLaSy4b02LvK+4jR
	 1iy+e/ubzQGdCUAoTIo060bBzNDH/4H1UdFQ+moPsDlL2dp6BPhUdpWVqw9xmN4tBsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD84606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 17:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QCQNA0Ac
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2837868e87.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:21:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923267; cv=none;
        d=google.com; s=arc-20260327;
        b=X+bJ+uVgg8CV45k1QBdSL3S21/MjCYmAHNfp2GFczHeh1WfZTmbqatwuPwYVU2oTnL
         aSJXe27GSScjYXdwsdq5BmlPvtbS0Yp77kF0W1ub1jg9FUWo9KYtKYZdLypmG+WlhmtF
         crM/JmcVJtZkLgww8/24H6vhPaemXg9gU/k2E3i9HHFUhqWfM58h/Hg/CYq09FkOWgmA
         YXTHL5d+N7KDW62vij4aX++uK7WYE1Tk/eP2mYFBfml9bFYRY5/kTAlWXEap9LepBuHY
         /ioNz24CJKOddOMcmMAo8trknC57wK2JfPLWQBe3NeCAG5itTGuWRuiIBi+XBA39N6N5
         BYGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        fh=EA6EEj4aesnHsXzlG/0Ayp/dXSuj0dqQjbeas07UQho=;
        b=ZMlGWa7hPipXGraxugE+v1sFGMP5Wh7aVg18NT41Up7KQzhxErQiB7GkM2G7ytGH/k
         lN+4vlUT17NB1iR/1qlABt1KZkLj2drKn2eD6Lur3S2vFZGDYx03So6fw7yJ6XLhQ3Sc
         Mld6VstsYhshHQlQHuxmA6YdveAQ8c41OZKp+fLsdpkemetHUfzhAIRBvGVr72UC/S9z
         naryDz08AMo0XQG1eQPUnlJ3Jd3o+pKX+hBPeKJesUEI5Knl3TOF7nrKfYvnnQ0m2YT3
         Cey3LpiqF3a0wnU+TPBPdb6WrNDI3nU+aB5UDyZzqCprc6Os3nn8hPyiTw4zAnjYjIan
         4eDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796923267; x=1797528067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=QCQNA0AcVQZR7GCtnz9jug3BHYmaM7advfcc0J4DeTBMOcbXTMdw5gt3mtaX2QuIGQ
         l7zIR4aE+lI97yJo0PXN/lc2GZnBbhwBTop67jGkmZQPur8lTRZO2HtzZ96exd0z4PfB
         s4vTVDpXznelk2/JIom6SmyMLd+8AKaRNlgpLPrKrcQKT6WW3X+O5H10NAMz+0dMkiJu
         994AGlFUR3/KNQ5RFnG3QnkeFZRYf3GxJbJB1vqWrZkexUzAsGFuBHW2MCruDYvV08n2
         HXFb8UvwIIrxVjvIoPk4cKogJvOlHmOrF8/9stqcSvw3RztDfReau6SFH3yV/rcaRDL8
         yjxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923267; x=1797528067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtxfJ8y0aN0FzFTkoSoi3TTNLsjGmqKFvLJxrwQLbtw=;
        b=FglJGgrNPMLWeZzX2+ccNtywfFAHN2b54hniVMQjxRfwGUFjfSBmMh1Za2YqGb7obI
         zXPHnnWXvD7mVc5rMr96NKLX3V8qSF06REqySW8JM8Wn9B/FhYgQ85V4gvEKk6U+Wfa+
         K4acDtUMblStWZj0jdB4VCItpxj0/F+/n8ydjmLSvjkHDu66aNnfyQnPtmttDuGa6FRN
         Fmr0YX1xGxBehRh8jZ1cT5Zb+DN8JhQRgdIy7xFIzu+O6dSyMERfwtjwffMyutdcgtcN
         RrqVT6gMWhOhho87l3UGXHkZoIyChwXqZrTRHlTYzqlGzr/3oe9IhE3r2Xmrpyup4+WP
         yTWg==
X-Forwarded-Encrypted: i=1; AL+hErF6ajDDGrbbHj+pCCrRYdv47Qh+l6X46ypIBidJ9Wrkt+qiSpalKHSvVRx2wHV09qNQPH+pvWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFudMhbXSrenO6fBG9n3feCFyYd/WeNoOB9n/fChhgcWwbtx1pf
	kinI0lBjeWYa1+nnvC6Tybl2cXBf81I/7wHizCyGuyXGEUyKB0ax+34Inx69dqehn8XctB/q6ou
	sK4zdsMkNcCssZl4U83QtVl/40hwBY1Rwibb0bXSz
X-Gm-Gg: AZFdTZdpIO1H+nQ0TVv3KiGKB1UWYa7c3e7AOrz8n5t+DwQ1MmJhqQK7ScAXEjioUIW
	/dQ5IIAP4T8djQgy7wnHgk+rcKgv8vyeiXM7li8iepqVGUZiGmEhnxqjYlb8jym364wEVHySQ2o
	/yMTuUxcxQJCZY5xxSINxY5hKiKmvWCRkQx37v0xqvdJB4sCMtAk8bZSj8povb3E0/rROVpDHhW
	2GB6brwWZ1/EbliOayIklJGMQEqwojm5kO8kcZa1nshkeM8ajYNUSvy0XKowwKFZ9Lln7FZcFxz
	clIe9bujixS0+pQoH2cFuE0PNgL8zH2nU/iDcIhR90tUODP9euwzMa6R+ps9474PICdTuQ4n290
	3ZZwl1Usqcj9saweq7r55RPimYbKe7UMLmg==
X-Received: by 2002:a05:6512:a8e:b0:5c3:a0af:b1cd with SMTP id
 2adb3069b0e04-5c3b4c6c36emr1859540e87.44.1796923266894; Thu, 10 Dec 2026
 09:21:06 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
In-Reply-To: <010201a25f722c90-0c396e17-2e43-48ac-b124-6c640f9a71fc-000000@eu-west-1.amazonses.com>
From: Andy Lutomirski <luto@amacapital.net>
Date: Thu, 10 Dec 2026 09:20:53 -0800
X-Gm-Features: Aa3M54q6kmsOpNy2_lVlo28TQOC2EqZzNql7nP2YJpJyBHcdMhjOpYiEp6QafLg
Message-ID: <CALCETrVFad+fNQ6_tfjdxDU8Un=Xp8YJmi4B0Ut-AqUa7KLa3Q@mail.gmail.com>
Subject: Re: [RFC] Delegating network namespace entry without CAP_SYS_ADMIN
To: Ron Harel <rharel@drivenets.com>
Cc: Christian Brauner <brauner@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Serge Hallyn <serge@hallyn.com>, 
	Niv Bromberg <nbromberg@drivenets.com>, Eyal Kazula <ekazula@drivenets.com>, 
	Gal Raifen <graifen@drivenets.com>, linux-fsdevel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:14=E2=80=AFAM Ron Harel <rharel@drivenets.com> wr=
ote:
>
> Hi,
>
> As part of DriveNets' ongoing security and hardening work, our team has
> been working to reduce the privileges our NOS runs with. One obstacle we
> keep running into is network namespace entry. I'd like to discuss
> allowing an administrator to delegate entry into specific network
> namespaces, without requiring CAP_SYS_ADMIN for it.

What you're describing is an "object capability" (where the object is
the network namespace) along with a capability to do something *to
yourself* that is inherited across execve.  They need separate
treatment.

For the former, I generally find that real capabilities in this sense
map very awkwardly to permission bits on existing objects.  They map
very cleanly to plain OFDs (open file descriptions, aka struct file,
aka what an fd refers to).  You could have an nscapfd that represents
certain capabilities in this style on a network namespace, and you
could easily sidestep all the DAC issues by using SCM_RIGHTS and a
little daemon to manage them.  This is also *far* more flexible than
sticking them in a filesystem will ever be.  If needed, there could be
a new way to stick them in an fs, but I don't think it's worthwhile to
try to make them be the *same inode* as nsfs.

For the latter, you can require either CAP_SYS_ADMIN on current's
userns or new_new_privs.  I think your namespace hierarchy check
proposal is both overcomplicated and probably also unsound.

--Andy
