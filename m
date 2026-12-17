Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478723;
	b=Li3xwltYFm/kvaYGoeTFwfXg8BO8dOK4o5ZuXOkAfSSTmuJ4eEniMtTTnSxjKSQ/X4Ow
	 4Z37IbbhYLHaa3+rmTMtVXVCDBjcpt4FjcIq1bnlo2d1hwkVQC8qPxmL0BH05JYMsbzko
	 BQ/uC7hhSKNlazvs1+VEa8Uc1YNBUe8Mxsyfx9yqvdEbO7ZduvdC+z/Ia90O5fdN6RFxT
	 wFbRKPnedneTsE5uNYyFZ3wK7UcrkXN/bC/85pa26A5jPKqfUwLToN4Mff8Kn3kHveost
	 SEyXvCHEd9iDKxda69/O2jdbJARTGeFlSlrlYLh+deu4LP0PIcNt4oowZ1BBUvRaEgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
	b=MGxLEr3rhYFJGTOZDJicbmxc+kqpEKCZrR6wgZWGcge96L8VTUwIfTW4xxPo4Cm3QTai
	 abswrmHbS08hUjti03Rn0+LgcD3A5wXrTksVJ4IqLE7SVTxfMPa7BFm5Y+nD0NSIo91R6
	 lFfgx0XIStpG/rDjaWqqTq//7gEzv+PJHYt9zn4EvzRXPtacq7lvhddbXR5j9/uzsl/zZ
	 ZaDXEWrL8evzaAOgHRv71oTfiXGk5HKkta9f+SfkBApPckqMltqQLbV/Ueyp/REcaMbha
	 L8kn/UgqyDJBlRveJSIKydru9j40LI9SueyR4v8X5BI6nx3eTOGiJwLpGXZr7xLJcvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="lGp/FqB2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADF1606A320
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 03:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADF1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lGp/FqB2
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so415348c88.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:38:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478721; cv=none;
        d=google.com; s=arc-20260327;
        b=UdEAPOTHhGDo1KE/ECP6VJVlfo/y8wh1+yNuzibfwEUDPF4jukyH6IR7m531pfLhwJ
         M4WwcbfymieREaugQkNmLubFsp1ImFTRzzz0IGssSz6opSJrpK7Suov0HmaGyYGhfbx/
         xaQWmhwsK5BqCqD8nyNPI/vnhFp8jdFyVqmRRZljZfFIFMVX67gOzlx+bWcp221XDT/R
         B34tVMeuBp1FhR9amJxvEHW5R9dFlrsBK+BBeqIUhEAyoi2zDmn+FMDbe+nBOzZnv4YX
         dg/9wecvIJqASAxEUeVOu18nhazugrY9VsXO7fbION87iKfq138UlLFe8EP8UAPv8moY
         8L6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        fh=7tn59wEple6MEmZ6HDkWzyNnT2VRUA1QaT3wiQdZ308=;
        b=D/rDkNX0GY1jmLUSGHRJE0dpIGAtwXpjZnjFQeNPEy59fu7gViTeKx4FLEkbl5b2VC
         KJpB8BvwZKHEEgBp2Q8diKp0E1PrJ7ee1MtS8KDwgosWT//jx4zSLUhAAh3DrWAxbSOr
         Afa2cp5eb3EXSuh96dL8muzVJNDUxIOTB4hVUya1rbJjXDjLUsn8wG7dcsw6wsvapKbH
         YOh+RvQkOIIUSpRiu+d/3INLikpg+0LytytGF5EnoZE/LEwn5E4dHb/aiLFwhEEuuJUP
         8y/zlkRsd8IjH/da/FsdL/bJGDxggu3i9v6V+d+QTLtx9n6Tm8GexbRR6471P+xvmwyP
         JIsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478721; x=1798083521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        b=lGp/FqB2JoHZSXFZP+/7WX4p4vRc9QZS0VDEiNnn3d2EiC1E6j3asoK7vq0Zr4zxZU
         z+R6/n3pOQt0/UC1/RsoPUkWvtbB2qERTPxM+ROUIGayPXmro2SbkB9dddBoF9Gifty5
         +VoIiiLZg7MMZDP8o1aQk39OiBab0bhBiwTyh2NeDuiOfGRA/obsPG1dRUlJ3A8RL7TO
         gm6jMc5rs7pXsedZYUfEfOJdGzHw0thjtz9SxfjjPDGxy815VXAGcnU8lsse4H0JOaaq
         WAcMmv6SKFhfhHthvEiWLr1HSHqb0zAU7WR9IlK1bilcodRecCqaXWfJRIDLlVE4iKg7
         Kgew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478721; x=1798083521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqP13xq6PHvPPBtdKYUcGCPNyaA2SOwObeJ/vHvw9s8=;
        b=IGplobawNdLby/IFrMHA/2Z8S3HSpxNHbZSWhjNbVfP6y1qGUMpGeDBi3mmpECrHxL
         5H/qvmH9lxNQDDuCdJLMm5dOa+2H31ipDQBY2WFuEQ6PBdCyB5lxfO9Ca1ShQqA/4zTF
         d78Wd+y8c5q2oxa5xcjIlWXAHJRSvu1+4OvO24a0wT662uZBcxfrnS7iximQRByzpHcp
         GE9yaNtqUi/EsUth/eHKv0gTl+8RM6LWxMQ7WIkn1RWArbFsRZ7DNsyfbDCb6eD10qnw
         LvkCgiM5G7Mtjmtc6ueC0n3gx/WkFhETw/5oA9aX1aG8GU6tlFZeuEGmGPmtGi1rbfOg
         UR/g==
X-Forwarded-Encrypted: i=1; AL+hErGlTGsyr5tFbstYvnqlam+N8tuN0hooP4ALt3dLa0nVoXac++dT72yC/qbHZ9TagkdKH4ECOmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+nYUUIlrtC8z7e6eBCUmI9JRxsZIQtikKOK2qT9Ay9cCRRG8I
	0Mpfu2Dd5LNQtoqiHeFa64jfZXlZjOX4XX/B3JfZkJTbbUwegGl7xYti6A15sIsJhLtspb6od/s
	lLQeN7rarN5NDDj1FCiHLnAq9sg3p/mUIF+t8ugI1
X-Gm-Gg: AZFdTZdwDybiSeD506/u7/g4/0cYFme9lM8poZHSxkuV59wLz7U572P3yOb0RugoAMx
	PlCSb1ANNt8HIN0cYLVqEZlvSylMsNnlo4QnxK/OuC0SQmK1+bfsnM3D/UkjtC/X4XjKK6G2Rdo
	kW52lZEg5bRX3Dco1rqNtEESas57LZ7IaJMq87zjJ1DCZdlM2Hy2SgA1+pzwgWkEQ7D9v0m9sHX
	6+AElZoNbRLXYgXkqiCDemK4WZKazbNQhPV04lq+BBH32JwP7J2pDgw2vyMS99bgTjpFW4wRRFH
	uhAG0xneWFbCE5FFaZmRxcgc0wqq9D+8yGLRsWlZGZ5UmYaPhdtOUrSTuWIToLrQhJsCdf8QgSj
	/QTN9Sv95J8M3LN+4D4P9WrTu3umW/k2rq6a5naC6VyTNeU6iALVVOn2zf2mDVW4t0XMYtSMmO3
	omvXlrxEFb/dwQ5KHvOOqqhjbs5EzJa4rUD3Jfm3nSysPLjqbANf0DqRQZtl3RBhGn2p/YPQ==
X-Received: by 2002:a05:701a:6955:20b0:1b8:fd6c:9cf1 with SMTP id
 a92af1059eb24-1bc0a21fd2dmr422070c88.6.1797478720640; Wed, 16 Dec 2026
 19:38:40 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216054342.1697307-1-kuniyu@google.com> <20261216054342.1697307-4-kuniyu@google.com>
 <361493ac-39c6-4137-92e2-aa36a8057226@linux.dev> <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
In-Reply-To: <DNMBNI6EYAYM.2Z0CIZ7MEPK76@gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Wed, 16 Dec 2026 19:38:29 -0800
X-Gm-Features: Aa3M54rt1jP-a5pF8_o5U6_wauSdmT4NFLSSJyubMRdzgPLnVyLFshVLUSKaGyk
Message-ID: <CAAVpQUDxaMpuRx+dkzdVAD47c1L9w=BMrwKV73sugww-sabk9A@mail.gmail.com>
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Eric Dumazet <edumazet@kernel.org>, 
	Neal Cardwell <ncardwell@google.com>, "David S . Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Amery Hung <ameryhung@gmail.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuni1840@gmail.com>, bpf@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:09=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Tue Dec 15, 2026 at 11:06 PM PST, Jiayuan Chen wrote:
> >
> >
> > On 12/16/26 1:43 PM, Kuniyuki Iwashima wrote:
> >> Currently, no test covers the scenario that preceding commits fixed.
> >>
> >> Let's add a test case in bpf_tcp_ops_hdr.c to see if 3WHS ACK for
> >> Passive TFO can be parsed.
> >>
> >> We could add the same test case for legacy SOCK_OPS later if really
> >> needed.
> >>
> >> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
> >> ---
> >>  .../bpf/prog_tests/bpf_tcp_ops_hdr.c          | 92 ++++++++++++++++++=
-
> >>  1 file changed, 91 insertions(+), 1 deletion(-)
> >>
> >> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c =
b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> index 244605e69e40..4f7302422f4f 100644
> >> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> >> @@ -71,7 +71,97 @@ static void run_hdr_opt(void)
> >>      close(cgroup_fd);
> >>  }
> >>
> >> +static int wait_for_estab(int fd)
> >> +{
> >> +    struct tcp_info info;
> >> +    socklen_t len;
> >> +    int i;
> >> +
> >> +    for (i =3D 0; i < 100; i++) {
> >> +            len =3D sizeof(info);
> >> +            if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
> >> +                    return -1;
> >> +            if (info.tcpi_state =3D=3D TCP_ESTABLISHED)
> >> +                    return 0;
> >> +            usleep(1000);
> >
> >
> > Please use a busy loop with usleep; the framework has its own watchdog.
> >
> > Nowadays, the host running BPF CI is under high load, and we have obser=
ved many
> > connect timeouts even when the timeout is set to 1s. This is especially=
 true for s390x,
> > which is just an emulator.

Good to know that.


>
> Agree. Applied first two fixes without selftest. It's not really
> necessary anyway.

yeah, it's mostly to verify the fix by myself, thanks !
