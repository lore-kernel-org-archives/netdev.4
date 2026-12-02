Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=uxKnJ61WQ8LbJCsZFOWbrfJcf9/Y/QyX3hUtQWmYbfJVGe98AwYsroMHgQrHypiByePX
	 XbhOqUExt/sndLg5iZ+gmd5T0BdyTgSyurLGkdDvTFWLh5N+XaAgn6KRO0bsPRU9V6bDx
	 bS4A9NOiozFzv1hFaAzT+lLtcTIHfXvT4aZeSNE7YNKN7hrY7rT70O6y+EEylZOOHILcu
	 zRyHV7x5ovBFEYBCCDzYHG/plyXb/Ggydy3eYPiR0uHreiYKFmDY6ttFPXXuE3uViI6FT
	 faPNXDcsBwW+7iNJJNTGo93vlN3ignCt8+yk1E23f24YicpLVL5VbJXbaEy3gZXdeEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=TH7HHg57hYQAOyOpbCSysvDg+inp5msI5AoHtOsnfRUAFZMzSw/1Ybrn670fJemgOK6c
	 P4G9onFsunY+XWbdhZtCJXKB2D32Q3ITR71x6KcGxPvS2DU/GY4VkVe+/P2zojhbucfuM
	 pCvgzx59nINrk3YatIGVBBZ5goWt7mUFUa9WcKlTJ4leNQEjwP2ufVUKNy/1hD5gtw3dE
	 9Wh6I7X1DhRDg8skI+3bqTS979M7a2IwW4qNDN9dQw5qOPhmQyMF+2jzFwsxh9s/z0T76
	 Njwt/2EoLnIB2T8ALkkIDxgBD5zES9dcrV3jBtlH9x3vKcWMp6k1f9t9u2IGgVYn3UQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB2F606A6B2
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB2F606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b600fae14dso5318753b3a.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=emkpKkR7h62t52PbnsOQdgulJcOshJQV5iDI7qnhBrut2KmXjfgatnzfa/SXaiViuk
         bhf+jAz/pVyH1tpezJryxViIMe/AnoZ/PGENIufeqIfdQXe8Ghyt2b/nMiFR0AMwjmKe
         y/LrutjT64i5/SNO1FdQ7oUxrxwKdW0v2nxoM1FbcqVOAnPwVzsiw5XdQqdbOW72qedy
         teo8jNxlDeasIpVn1cflwAUWAmeWwokZqEKr0BhZ+4dv8ileFtO8wOJOHY9Kbu3yIaO5
         KjP607Hvjlb6FesOeNt/v7ZC1n1uNSSm3v6FirwV2t5chmWh9Z1BKE0tzpGfR8hhFrHk
         +XKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=OtK+7ewSQx7xjW9C4fQtkQeLV1Erl0GxbwtthxjNx00=;
        b=O96iOwNQP2Mw8uwHszqgg8ui7/mld/WpKr4gTzPsfz8uCUNB9LlXu9yaY5v1EF77/O
         fGQ++YgRMn68s0GEDkGUJcXMiKwxbBBzW2U7YK0OwOYsSk9P6CHctrfh3jdVq/RQjj9S
         +4kK0WZdlZ+k1MoOpbLFkM3UX9LKCWLu1MUib9NPGwg5dffYfMQbqqtCqctuqS6WM0CS
         duOqWqQwMLIICdGMNvsNOInJyYMxlnBQUZ1yNgCIn01ymirUvBYivQE4ENVVZ3G2keNc
         VerCRJ3h6hjvuY5q77DIaeBybm5b2BcXuWIVVgXKZyQDB1vbOSn4L5IXuug0yWlkWhgI
         2v0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=MwnvL670sKYj373CzZlHMU+G2mb0hnDBc+2fXHx+njQp/AaEWHgMkrtrLliz/xruni
         0/y62eBCaXU2PPWECvvy6g8oO5v8Mx1RtT9GK9fgggnYmCKG6fukcdEbVJIOSbFX3ph3
         CfH3ZXHQtjesrfSzP+kBSQLTreFXq5O0xTTc21JhrUWgY7SvZY77hkdJH/++1IGJyDXU
         BOgXfRW3i8CWxuo3LbpkaHOmUePQxrUiPggbcbA97oURe1k97nlTEfUp+9BhyLbD9djo
         rsXWc0+OHsci/hPZA529XlZ+CcI5yWIFbZYysFaKUFs7SfND5KNnXaqayXKSWQx6NB8a
         Bjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=ckbgb0/Td2ILE+idIkLvmjax8+XznZ7ZA3ajKGZRdCF1maU3bz+c2QHQOjLTKs1427
         wGsbU4No/0gXXJnMpstp6Ya+UL8go8YNijg3xP6TPLpDcSICDxFPBnJe1vNov5hbkx7S
         WM/3t8MbEEmrh627TkmBEWWn6MOjXlI4oDSILaQtG4To9wiLZMa6JNziEUAy+CPQgrY0
         mRpVhPpXwCxjeLndAFUO1QFBhW+AIKVL2W91+44kwlFp2M2/1rpIMx1YsNtiralgRDV6
         qHBQtpw4J6t1gWaK3ViLHU7jPKR9hchYjWhg/9Fsd33DHrvWWF6tlGUadTyR//mIDIeF
         Qj+Q==
X-Forwarded-Encrypted: i=1; AL+hErGx65j9e1XrOthatRP37p9uepiinLjGK54n9U3MKbp9HbtkW2WYFE68BapN9HFmyHvDSGY5Cds=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EqOi0ZDtASWhyTkrKauiU8Gbnk/i9J6BAfQeAXdMbOZgXWt2S
	BkV5yA1q/sSYWGYpCIEv11IGn+SMcQp1md2qC0UTn0mbbodgniC0lf4cCsAAxsdzow6HvBbm9IE
	uyiyzlaYpEvPmcwtZ4jzqoeuNFygdLtb8NVOiHCHq
X-Gm-Gg: AZFdTZch/T+nIR5sdxq10gG5gXbPkPdllepMY3/gQ49COoTrq/6omSSrNUHrTH46k7A
	J4PhMYMlKFUwEcNo9XFsTORK4K136YocB0MQm7AkaqbVpTZ0FJDYslWjVBxtSg1iL70pFHe1gZu
	1zezf8fnUinj7G49QzABfQkbUdX4LZibnNoZ0c/SIMWWO4MtYjco32Rmb8xdxPF5DZ9SM0w7DC2
	AF1VSs2a6NSSLRR95nKpGibQyVl6/+cX10hUlwA1nL+fBcsyNRLIctL0D79m5ak+VlDf7kCoCwJ
	1yHU9rDtAb/mR+bkeBzbVbb3AvrUwAIBbdPIXQ24ohBnxJvA7f8/sJAMYYNlXvDBDysmzlS7Yxv
	fb4JvpS6kBiNuqqAipeWTJFRnVl37aCnfXbvKtktk2a7LX1JV8zYLZd/kYmaKiNAs+dIz
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
