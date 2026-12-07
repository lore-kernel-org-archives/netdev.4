Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662771;
	b=wutf+AgUJ8tXmc4H9uUipMQtYwpX3qzm9cjKXfTfdxC04z9lLMdeCBgel7whZJQScAnl
	 jOYx/9RfKcvs3ZUVtfim45xMfIQjUuFZK0nDYIzIAvYadF1A/W2pSoNF1Quu/Zq3CkC7L
	 WuMMBEMSUX1i/EARqYluhCfYuLi8VYuv5CRVwa/h+29m1WyDAQcmYr22O4umtDkKnOYI1
	 O3VSuWYlnOSHDPzILxMCy/C0EfVSqo9yiTSW2MhnlJHGp6W4uNe9pTt4IeFAywcni5UC7
	 NgiPqYtevWiQihaAKYt3BFbHOd0rOBf1WUwRebFRqHtuXop9Dy9pVtBDYLGFusxT2Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
	b=xU+ECHVX9YPitcgRLxkLLq/PGudFWy+6HR3kLEXfZFvgTFh2qBKFNpeyiPYHtk5T90DE
	 z59waO6dvZ7fqmAapn1Lq3ohdL2MbjnY/KKh0L7FzIyf/FkcwwnUSM5Ohc41h5Fwhsl3n
	 0iiAkyxFbX0y+8wEBLV2nwwymmT9djJuVNvoikDUT0gwVVkS1qMKQacm7Yaa+49507CBS
	 xfVHiirTBgpD0U7GMxlqoYKhikoPdks0n9mOH+0WQY+GaT+mkrv0ifZz5LzDuzs4FgX2s
	 XCW4FlXC3dSJcKkW1jPwqV6yd/n+poQZk6xfU52o949bs1For35XEAaDmdux+PBI7aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg3zbfSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A2C606A68B
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1A2C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg3zbfSf
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc758830601so2484282a12.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:59:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662770; cv=none;
        d=google.com; s=arc-20260327;
        b=jkFtFHAMYNEm8KFotxVzUwQvPsc+cRzhQz3H/RQO+8rDgo8+GknSORZ/x3XxJ67npn
         2oQTeLgMYNF5bx9nrO4q+XX+Z/dk2q3aVnxVZf4bASLjRfKhjDI1Qm7TZ/BFHIq0869c
         makk/JrJTU9t/rQhHKlaxHJMFk+w/U2UP0RNjhxhyDIC+Gl4vwCzF2EjY9lHDS+lzZ+0
         RfONlQIEP8lucu7vwNofK2amW8cAD+TPFnaDHr6LVylo+q/I3R2CbFfqLVr/lkyQc84Z
         Gc8mVqT7VTC7P844+OA4Cn6HVFwEpwnA8XTGsp7gxu4sGaHoF/N+KgyeX2MgsPPQKh7Z
         C0mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        fh=u6UQdeoQNt5Hs99R0uNIERgm6FOvMe60ADN/R6u5rdU=;
        b=IZoFwBaZPa+oIUDF0Ar7Ko6wp3uW0RBUm0X5Dv1mn8Pi/v1VZpf6Pyxbcwd1We2tVU
         p0/sKGUwswaVWX6vqEt2rVFKqI+bHHsVsiNLUbLx5gZkGtSS0bMevNK5/8ucdqpfXYDK
         XxTJ2gTZ1zNhslX6d9wa+8pcgNxAyJiUQ6LNoMXJht3vN4xADf65UtRufMTeyllZWv08
         em+rH49IAJ3VnUBoM+7pJ49oqPSt5U/MTFdoAWnlrISHb/+uvZGYn/QdGlLtjejEM+Ku
         TOaI4rwfgUHoi5qxk4+lWaV2STFojX9flijRYwUJZtVOQzIWEhvUb43LwsziTXMcl8iX
         C0vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662770; x=1797267570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=yg3zbfSfA3uN/IRqvcdsIQfaH3NFch5BtmIDmrabS+71u0gJ1l1acU/lUZ6/ZF/9Zd
         OUztdWWCZzyUzlz9VnWNuui243rc6XtK/TPr1Bap+FPQCdvZChxFygzdIdWesf2CJeFq
         pKf4jHCN/MoXUEDgwdfmC+U4OsfHRv/QaBfBxOaSAfwzARKYJr5UDQHdTdBhgWLI1G6u
         6HIU/OrY4Rj6yTE/c9YO5s/mt5lwBvxbtPo7jlL1EjuSy32Ci9hLXzp5+Jakqb7ubBZm
         ri5jAcjQm2d1CG3YCV4S0Em3/frKIj8fkzl1g0+0+4UxwnNlLun7lD1jC+MD03m/1UtJ
         Ep4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662770; x=1797267570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=j7DfMvFe1+dPRBbY065F9rc9IzbDLqgJJut2ME4YMBzK6NWF+FkxprYFNiNCX4C+pM
         7MP3j8qrYHalIeN0Emkj16s8jBDwEbvEXYxcBTLABSMiVrQGgiIMfzyJVjhxLL1xdg+/
         8UEaEM1iO+jdfg42a7Afp0QhKeYprV/4/vnbfs6eAKDx4EtOxPZyGRueV0JrMfJJ3rou
         jzwRQ6btW/44mCNDf7KtOI3nMRmXl+3K48QOWBjJ/j1AInNuuB/j0IcM+QNUkouaBPyV
         uzbxp0lIxQuXJ0REjhRmhBj4hVvT++ylseqtTAcHNIm+05KBklgaQXKgSlJm2EREvPC0
         BB1w==
X-Forwarded-Encrypted: i=1; AL+hErHgfo7Yd6J4HhxLUb81yMBWJwUtJTbE4UelG/zWRnQXggLmdsy8SwhEl+ceD5Ie7e00tEleIN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J+hIh2KWBmI76T7119Yg0BNs+qwzWGC7Ycpbzj+hxHx3mq/+1
	fb5FkSoOzrdnsw/olG6hTHxT/QQHT/1SqMyCeqgXntE5ZcOJjgQUfBnrZdI6WP6Y8SXTZicoESr
	jOd8CpHpOz29CsWye2oonMN9v3lHgPhY=
X-Gm-Gg: AZFdTZcTmC0I1vfSC8c0w7iKcYHuRE2A2lOvmGXOJ0SmC1i0mYQykCyWUGQ3ed/X2P3
	3Nu20QWgGRpE+n9IzSNnoFJeAUQEjuvRqxmEmdkWD0RnvoRaXqWwXGCqSYjxEe1dxc0r7Xxm7zB
	juSnVfs3DOL+4J/EY3Yzk5ww1YaPtfxtosuege2NKFyCyBCXaysAz5LtYwRR+fekMR/rP4bjKy4
	gJYI12dynW1CeQaQunfox02cA2ebEy8AMRRyj8Jd/vNoZjQhKj46JZaZejLsvzbxTj40SslIw0r
	Kzap9rtLQ+RRI0hXOG1al9ULcGw3gWaUvE4+awk3AzVgFELZ+9FiBtRk+ClK+tgfKD7PDen9nKM
	ZrvfPe+5Y5qyjTIHFUqIeTrWqKwzfjq1neSudKPNRFtrRLk5YpxYnYCtiZrCg2LVxUrdh+RDKAK
	Ttn/EJnuojnujZRN3SoV7Nx2sgZJB5oGc5LP7RgRnX0NM91Na0aL4U8PNlGA==
X-Received: by 2002:a05:6a21:3a46:b0:3f9:ceaa:90e with SMTP id
 adf61e73a8af0-41561744046mr11360651637.23.1796662769798; Mon, 07 Dec 2026
 08:59:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201174440.1437470-1-irogers@google.com>
In-Reply-To: <20261201174440.1437470-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:59:18 -0500
X-Gm-Features: Aa3M54rMBebVMQT_6uuDv9VxTkiUKxQ4wdtoPRexuC_ayMAbU_SxFth3C5j-BdQ
Message-ID: <CADvbK_eZiJ5jLQa=hrrcu7=9pgg2m_QKiniV+nbEcCJ+4FTAng@mail.gmail.com>
Subject: Re: [PATCH net v2] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). When that happens,
> proc_sctp_do_auth() stores uninitialized stack bytes into
> net->sctp.auth_enable and sctp_sk(sk)->ep->auth_enable (leaking them on
> the next read), while the remaining handlers validate and apply
> uninitialized stack bytes if they happen to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_probe_interval(), return early
>   on reads (!write), initialize old_value and new_value via READ_ONCE(),
>   and only update the sysctl with WRITE_ONCE() when new_value !=3D
>   old_value.
> - In proc_sctp_do_udp_port(), return early on reads (!write) and hold
>   sctp_sysctl_mutex across new_value =3D net->sctp.udp_port and
>   proc_dointvec(), writing back with WRITE_ONCE() only when new_value
>   changed.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress with no KCSAN or lockdep reports in
> SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh (all 24 IPv4 and
> IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>
> Notes:
>     v2:
>       - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>         proc_dointvec_minmax() (Xin Long).
>       - Return early on reads (!write), use READ_ONCE()/WRITE_ONCE() with
>         new_value !=3D old_value gating in proc_sctp_do_auth() and
>         proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
>         new_value initialization and proc_dointvec() in
>         proc_sctp_do_udp_port() (Willem de Bruijn, Xin Long).
>       - Reproduced the unpatched stack leak/-EINVAL in QEMU with
>         CONFIG_INIT_STACK_NONE=3Dy and verified the fix under
>         CONFIG_KCSAN_STRICT=3Dy, CONFIG_PROVE_LOCKING=3Dy, and
>         tools/testing/selftests/net/sctp_vrf.sh.
>
>     v1: https://lore.kernel.org/r/20261119170342.1508789-1-irogers@google=
.com
>
>  net/sctp/sysctl.c | 150 +++++++++++++++-------------------------------
>  1 file changed, 48 insertions(+), 102 deletions(-)
>
> diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> index 2b94c211427d..51ab1df526d9 100644
> --- a/net/sctp/sysctl.c
> +++ b/net/sctp/sysctl.c
> @@ -45,10 +45,6 @@ static unsigned long max_autoclose_max =3D
>
>  static int proc_sctp_do_hmac_alg(const struct ctl_table *ctl, int write,
>                                  void *buffer, size_t *lenp, loff_t *ppos=
);
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)=
;
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write, =
void *buffer,
> -                               size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write,=
 void *buffer,
>                                  size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
> @@ -98,7 +94,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_min,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_min,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D SYSCTL_ONE,
>                 .extra2         =3D &init_net.sctp.rto_max
>         },
> @@ -107,7 +103,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_max,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_max,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D &init_net.sctp.rto_min,
>                 .extra2         =3D &timer_max
>         },
> @@ -419,62 +415,6 @@ static int proc_sctp_do_hmac_alg(const struct ctl_ta=
ble *ctl, int write,
>         return proc_dostring(&tbl, 0, buffer, lenp, ppos);
>  }
>
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
min);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_min;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_min =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
max);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_max;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_max =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
>                                    void *buffer, size_t *lenp, loff_t *pp=
os)
>  {
> @@ -489,22 +429,24 @@ static int proc_sctp_do_auth(const struct ctl_table=
 *ctl, int write,
>                              void *buffer, size_t *lenp, loff_t *ppos)
>  {
>         struct net *net =3D container_of(ctl->data, struct net, sctp.auth=
_enable);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int new_value, ret;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.auth_enable);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.auth_enable;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0 && new_value !=3D old_value) {
>                 struct sock *sk =3D net->sctp.ctl_sock;
>
> -               net->sctp.auth_enable =3D new_value;
> +               WRITE_ONCE(net->sctp.auth_enable, new_value);
>                 /* Update the value in the control socket */
>                 lock_sock(sk);
>                 sctp_sk(sk)->ep->auth_enable =3D new_value;
> @@ -525,36 +467,37 @@ static int proc_sctp_do_udp_port(const struct ctl_t=
able *ctl, int write,
>         struct ctl_table tbl;
>         int ret, new_value;
>
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> +       tbl.data =3D &new_value;
>
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.udp_port;
> -
> +       mutex_lock(&sctp_sysctl_mutex);
> +       new_value =3D net->sctp.udp_port;
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               struct sock *sk =3D net->sctp.ctl_sock;
> -
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               mutex_lock(&sctp_sysctl_mutex);
> -               net->sctp.udp_port =3D new_value;
> -               sctp_udp_sock_stop(net);
> -               if (new_value) {
> -                       ret =3D sctp_udp_sock_start(net);
> -                       if (ret)
> -                               net->sctp.udp_port =3D 0;
> +       if (ret =3D=3D 0) {
> +               if (new_value > max || new_value < min) {
> +                       ret =3D -EINVAL;
> +               } else if (new_value !=3D net->sctp.udp_port) {
> +                       struct sock *sk =3D net->sctp.ctl_sock;
> +
> +                       WRITE_ONCE(net->sctp.udp_port, new_value);
> +                       sctp_udp_sock_stop(net);
> +                       if (new_value) {
> +                               ret =3D sctp_udp_sock_start(net);
> +                               if (ret)
> +                                       WRITE_ONCE(net->sctp.udp_port, 0)=
;
> +                       }
> +
> +                       /* Update the value in the control socket */
> +                       lock_sock(sk);
> +                       sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_por=
t);
> +                       release_sock(sk);
>                 }
> -
> -               /* Update the value in the control socket */
> -               lock_sock(sk);
> -               sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_port);
> -               release_sock(sk);
> -               mutex_unlock(&sctp_sysctl_mutex);
>         }
> +       mutex_unlock(&sctp_sysctl_mutex);
>
>         return ret;
>  }
> @@ -564,23 +507,26 @@ static int proc_sctp_do_probe_interval(const struct=
 ctl_table *ctl, int write,
>  {
>         struct net *net =3D container_of(ctl->data, struct net,
>                                        sctp.probe_interval);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int ret, new_value;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.probe_interval);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.probe_interval;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0) {
>                 if (new_value && new_value < SCTP_PROBE_TIMER_MIN)
>                         return -EINVAL;
>
> -               net->sctp.probe_interval =3D new_value;
> +               if (new_value !=3D old_value)
> +                       WRITE_ONCE(net->sctp.probe_interval, new_value);
>         }
>
>         return ret;
> --
> 2.56.1.839.g22a8290db9-goog
>

Acked-by: Xin Long <lucien.xin@gmail.com>
