Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347954;
	b=ESX7fcbjKcKCmst36xYcNXblfpobxGq6s2+j5KbnX8O8nQN1MOMhqI1WP64Ex54dnI9h
	 Z0+Ct46ZppJc+TZ8pQuxOAtvnQaNUPPdfLm7tzavjDWTelbwi6xPv8IW4Zz/OZmuoRaDI
	 X0a0G9pS8StQCn+Ns5NFqb03MCTnCz89Bdo2fAmesPcHySHt7EHiW5SyUhCGdd2ull1LN
	 Hk+nBVRgjMN471pFMD9GW7+Trk+C8ZjGiCFHoDzYe5aCpJqwPlIndO5YX9HNNq37HXm6T
	 9iXDtRuhSO9z7OhGlERp1xfgDn6v94uTF7gjFpB/DcjZ/bduHouLRnGNjMwwk7UPObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
	b=Z+U5ZKJr+Kw3Ktar4W4PTWz/LZ4DWcsShozpysQh1M5mncRUHNeCy86y7OrCD8hTMgeW
	 nCKQaY+Zitzxq3QahAVdzGBe8tcY70rM/ZiaGwhATYc73NwzjsEW1WLi9I4YOiDs2WNsx
	 XyxrV4rHoeJHQNCPO/64B0iEkRymC87cZ6w8gu/6BYvll7BmAmfxCZ+DH0iHZnM2hi/jZ
	 zbi9p6TN2E/cQh8/SOBMCp00uLCX/iL5rFv8krSbKccpN9RKflcqGthEBzWhNUfLdTJ5w
	 6Zbe+pzESy9xHLRU1mP7WrI5OpNX3pbMUSxZIENBd1NlWsBQGkoxZ4f1vffCl6A1q1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERG5jTmm;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C655606A334
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 15:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C655606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ERG5jTmm
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so7400045e9.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 07:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797347952; x=1797952752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
        b=ERG5jTmmFK0weiO8ZdcjCE4VzxpRyW3IrnxBa7QFDqOfWb/lwIgd5GbtB70jDRtKVk
         QlL5QHMoA26c+odq+SbFx8BMckIUuOb7vufCNvfRYK/MyMjq+gQ/fnQwo5XJI4euhMDl
         No9ruy+emYvGiBWr7BTV9TF0KvbYxQN3evVIrFUUlC3eEqjDZyaVJRI6Lag9unAJun1A
         5eA6ucgEZlVcH1T9D1xzKdNAjJWncV4vakVIBfrMS81wJbK2gq8JVDtzZ+G/q9azfFap
         4pSUXHmnX1FtOlkv5GIFHgxLn5/n16HrUUhWkxI9fBmSaN8LQYkA4Uy7BOCRjS+S3E07
         j65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347952; x=1797952752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7hkourcSE9CavP9AFzvu9cGoIdsYPD4wYDqJZ4E9fAw=;
        b=J6peteHcalWjF/PB3clQ1BU63nuHoXST6dsIlkmjg11xi9zkke1r7jwTF/62aM1xh6
         swVqw6UN8Od9zqFwe0TmwCzh8zgk0UH4+VogRtdOCmBOWt/W7xY1K5+hdtC5XjbPE6VT
         xXJiqCIUP4qHNuPrq03jbKKM6dBOaEicvyJ83f9a8xvUjFgy+JY2DGc7r0jUJoh5jevf
         nVQnJovZ7FH3wFwtqjQyE7XFmpSbM+3XfSB2KySi2Y+wizEaxA+Ki5w3RfU/HpGYQyHw
         ps2Z0lq1aM5pdiWwtkKbPpncH+dgn+OYv47emK2R9FZFtmZAxJpuI4CNPi6wyq/AxJKM
         SKcg==
X-Forwarded-Encrypted: i=1; AL+hErFyxmA10yu0LIHTD8CytVgF5jWpJyVdxai8m1XCIl0T/foyylDj74z0VL4zb8MEWcOhYk7KtOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQZknwZmw78DYPP2r/MQKTErKQUV8RFWbVGZBiqK3uh+XT83i4
	DYJx8Sg0xpnldYadPdPbVreaHPWdwSeQ4/PGMivRd2OBxkT3+tdbBW6rK9m6XCO4y63C+fFiZ8m
	0Zu8c8w==
X-Received: from wrpz1.prod.google.com ([2002:adf:f741:0:b0:4b7:fd6a:1010])
 (user=gnoack job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:4513:b0:4a1:da58:1ee
 with SMTP id 5b1f17b1804b1-4bc368c02acmr199060215e9.31.1797347952150; Tue, 15
 Dec 2026 07:19:12 -0800 (PST)
Date: Tue, 15 Dec 2026 16:19:09 +0100
In-Reply-To: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Message-ID: <ayFabYutgXp3UohF@google.com>
Subject: Re: [PATCH RFC 00/13] fs: add seals to open files
From: "=?utf-8?Q?G=C3=BCnther?= Noack" <gnoack@google.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, "=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?=" <mic@digikod.net>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hello!

To start with, I have huge sympathy for this proposal.  If I am reading thi=
s
correctly, stuff like SEAL_BENEATH would make it possible to build Capsicum=
-like
sandboxes where only access to certain directories works (combined with fai=
lfs).
That would be very nice. :) So, all wordy responses below are in the hope o=
f
driving this forward and weeding out issues at an early stage. :)


On Mon, Dec 14, 2026 at 02:37:33PM -0500, Josef Bacik wrote:
> If you pass an fd to another task, it can do a lot more with it than you
> might want.  It can open the file again through /proc/self/fd with a
> different mode, do any ioctl, fchmod() it, connect a socket to something
> else, or leave a directory with "..".  There's no way to tell it "this is=
 a
> handle, use it, but don't change what it is".
>=20
> I want this for cells [1], which get their files from whoever creates the=
m,
> but I think it's useful for everybody who passes fds to something that th=
ey
> don't trust.  So this adds seals to struct file, a bit like those of a
> memfd.  Each of them takes something away from everybody who has the file=
,
> and nobody can remove it:
>=20
>     F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
>     F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
>     F_OFD_SEAL_META      changing its inode, like with fchmod()
>     F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
>     F_OFD_SEAL_BENEATH   leaving the directory
>     F_OFD_SEAL_ADDR      binding or connecting the socket
>     F_OFD_SEAL_SOCKOPT   changing the options of the socket
>     F_OFD_SEAL_SEAL      adding more seals

I assume that "mode" is considered part of flags here?  (Might be worth
mentioning)

Minor wording nit: s/changing its inode/mutating its inode/?  (The inode it=
self
anyway stays the same, but the inode properties change.)


A question about F_OFD_SEAL_SEAL:

You are not going into very deep detail on this, so I assume that the purpo=
se of
SEAL_SEAL is to prevent funny "spooky action at at distance" interactions
between processes that share FDs, such as a parent process opening the FD a=
nd
sealing it, passing it down to a more constrained (sandboxed) child process=
, and
then when the child process were able to seal the file even further, that w=
ould
then affect the parent as well?  So by slapping SEAL_SEAL on it before shar=
ing,
the parent can prevent that?

(a) Aspirationally, I wish it was possible for the child to seal the file e=
ven
    further for its own use case, without that affecting the parent's use.
    (Dropping the things that you can do yourself feels generally like a go=
od
    thing for sandboxing.)

(b) How about programs that already do file descriptor sharing across proce=
sses
    today?  Does that mean that they would now have a spooky sealing intera=
ction
    that they would need to fix by adding SEAL_SEAL?

    (For example, if a program seals IOCTL on its stdout, other programs us=
ing
    that TTY would presumably have issues detecting it as a terminal,
    determining terminal size, etc.)

It feels like these issues could potentially be prevented by rooting the
sealability of a file during its initial creation at open(), socket() etc? =
 That
would mean, either you'd have to specifically make a file sealable during o=
pen()
so that it then *is* sealable (preventing (b)), or you'd need to just direc=
tly
apply the necessary seals directly at file creation time?  (Yes, it's just =
a
quick idea, I don't find the idea of adding flags to open() very compelling
either.) =20

The other alternative that would address it is presumbably to attach it to =
the
FD like FreeBSD did with FD_RESOLVE_BENEATH, so that the flag does not affe=
ct
other processes?  That feels a bit cleaner and then presumably wouldn't req=
uire
SEAL_SEAL?  On the other hand, it requires more care for propagating it
correctly (e.g., https://nvd.nist.gov/vuln/detail/cve-2026-101306).


> Landlock and seccomp are for tasks, so you'd have to set them up in every
> task that gets the file, and they can't tell it from the other files that
> the task has.

FYI: Landlock does track a small subset of Landlock access rights attached =
to
the opened file (TRUNCATE and IOCTL_DEV, and probably the one about metadat=
a
editing in the future) - these are in the LSM blob in struct file.

When you pass such a file to another task that is not in a Landlock domain =
(or
that is in a different Landlock domain), the truncation- and IOCTL permissi=
ons
that apply are the ones that were in effect *at the time of opening the fil=
e in
the other process*.

FWIW, apart from these access rights calculated at the time of opening the =
file,
you can also inspect the Landlock domain that the file was opened with thro=
ugh
->f_cred on the struct file, so it is possible to tell such files apart if =
they
get passed around across Landlock domain boundaries.


> FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the fd=
.
> The seals are in struct file, so dup(), SCM_RIGHTS and so on don't have t=
o
> know about them.  The downside is that they're also for the task that add=
s
> them, so if that still wants to do any of this, it has to open the file
> twice.
>=20
> struct file grows from 176 to 184 bytes.  That's still three cache lines,
> but now ioctl(), sendto(), lookups that start at an fd and so on have to
> read the third one as well.
>=20
> I'd like to know what you think about the whole idea, and also about:
>=20
> - F_ADD_SEALS.  Bit 31 says that it's not about a memfd.  fcntl.h reserve=
s
>   that for signed error codes, but it's never returned.  F_GET_SEALS has =
no
>   argument, so adding 0 seals is how you read them.  I can also add new
>   fcntl commands instead.
>=20
> - F_OFD_SEAL_ALL.  A newer kernel can have more seals, so a program that
>   uses this may break there.  Without it, you'd have to change all progra=
ms
>   for each new seal.

I agree, this feels like it is backwards incompatible.  (The reasoning is t=
he
same as in Landlock, where users also have to spell out everything that the=
y
want to restrict, so that it is backwards compatible.)


> - Who can add seals.  That's the user who opened the file, or CAP_SYS_ADM=
IN
>   in that user's namespace.

From a sandboxing perspective, I find that making decisions based on user I=
D is
always slightly irritating, since even within the same user ID, there are
processes at multiple levels of privilege, for lack of a better word.
(Different AppArmor/SELinux/Landlock sandbox, different seccomp policy, loc=
ked
into a failfs, etc.)  When talking about processes, ptrace-ability tends to=
 be a
better proxy for "who has more privileges than who", but I assume you can't=
 map
it to that any more when you only have a struct file?

The use case where UID-based decision making doesn't work well is the one w=
here
a process launches a subprocess in a more restricted seccomp/Landlock polic=
y
running as the same UID, passing down its pre-opened sealed file.  In that =
case,
when the decision is made based on UID, the restricted process might still =
be
able to seal the file further and that will then also affect the parent pro=
cess
who shared the same struct file.

=E2=80=94G=C3=BCnther
