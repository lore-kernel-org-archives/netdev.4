Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=y1JuPMNv4tvaSOc93oRtxmKyni4vVYHMdjIPlTiTuVuti3/nsct3J9bKnFOZ8sYAkHeO
	 kMKgPYaNferxHsg1816trWTCQmMiCSz1weAlApAMUieYtzt/+S5pWMXclshTj1BWqYtlC
	 fJNJc4mGv9QaUU2Di3ZZxSFthUVmflWlfNi8iWZ2ZOyRc9m/gCLMEOtmrVw6gq/lB3hkn
	 ycOQN/XOP7xzDvii5xXTQwBRg4DwWRgLiRExviTknBWPaehEXfvp8aTntAc9YU6VLB2OL
	 x/o6vQTqq7cjmdpxjgqqZMJA05qCmXdgYO/jp40nuEuoCnvfxd4uKplsjRmB+LL83Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=bu5LKm7E1QCr4RuXnMQ+BMFQCZ6dM5+lyHmVwkn0ndKXd8ApPXTbMc26IOR8EIeEMfAU
	 NcbjbooC/YPf8qjMbwLjuzDquNaB84gqbDW5Q9L9Ro8rEBx2qsT7bIg2QUNwx8vifKiJj
	 nUZU2v6r1WmkmljIT7bwjNBzKZeaiSGbd2UnscVsHTT6oEj0jZsafLE/TNK1Q389xwSDp
	 /tSO0nCikpC8xcBa9bt9xJIc/4DyrT1RNL07YBzSxcFBO4rGx77V0haLYxRQVAp2nteCR
	 iS6SzPB9eiZokC0qHQiFv1B/eIQKWmDfvnrusx03KTDFLChSc5TQduRKhblXJFJYSPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2F7606A327
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B2F7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OCKXGXGi
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cddac941ed1so5653677a12.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=Kk9OtkvNc3Vmij1w+UyyRGLGBgAk72yvs/HwWa9f8yQ0Kxh2uzW0QNm6jswdkR6H1f
         EK05UKwG17Vuwha5XP0phH+mP6E+4vIgMuVia4x8xdWQj2K4TUaHF0g+X9AUfKcvlfpu
         W7kVVi9INkKNz7uhVZIyoidwGpKZNzfC9lIweEQtnbTPV/ylYeYcbNNo0s+eqgdkM8/Y
         eve3zSJVEX/C+14PZ/Ae639qWGUjYz+8qqONXZFhPqkJ0/5Qtc1HUS0xjgmDg4by4Bak
         56V6hsAedEaAfgLlBoZ0Kx/c7euT+tu3RRUWhenA7xPesu70ZjyLlloz8A3nI7h5/QW7
         ahoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=TzbykdlEC6+Uol9t44pVWUgo8FVUFUoPK35rpD8bJxk=;
        b=X0/EuQDZiCwtjzBb0oU5ykg+ceJ1v0O3hSu2wBCW2YDrib1gspseX98XDk3kfKMMw5
         28jt/kFevDTVInkZ/v15FSbEMAL/mFf/huQOHLvqm8uQHqq8j4SZHa1bhmX40mUyn8af
         3NqvWkaaIZ0ELAzEDjShV+PyFn2JAvh47lngN0OHihaLfkHhYQSgM6S1Tjej978zOR21
         naQRta7deEXd3lR4ftMc7jq1QYYgL4t02QNfzMCoxw4OwUSjiF2Yjrk6ubzjFFqXot0N
         nItlpuM1kHQNdl9UJEN3fTNwgTJguGzUfXJ77xHeveHEVhVl4r033Iej1FrRkOBMidW2
         5yvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=OCKXGXGi0f0rXIpCHVdCLpM5KTYfgo+3pPStnDMbmeAAGyTbh3d4jCgi8TnHU6eNrz
         HXaTBCijlgjPJuNKpqktO9Vfn3QjHmpX7te3u1IPBDLV5bjrpBm8xgMC8rue4RRUPOYZ
         8t3hPsRDd4l5j00T9855UArCqKAHl0MSZLIQi+xSNyJklC7AqLtM2p+5oIJyluhb0csH
         kAgPfKGXyjlm/kW/NeuM+YW0+Crff0SqWTjfdDLNPqPbIhY1+LMbParjnA2FN0UoR8aV
         6uk+U5eilF5zuX3zZNbOk0VCGWDCjqI95HwwhDYuWtJfVA34pdUV6WTidovjTW56YLaA
         druA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=kBhIo1L02a8YhwMi7QyS798hs3+FID91h6ipPDW61r8w8V9nFTwNWpfoxld/bk2nl3
         4lnYzLK1MORIqx2jxQbCs8EdJ4SVwSAK3/7YGA3tGRRJV1GhewUQ1F2fo76iKvSP1vPt
         LtI+Sm0cPvpBlyphU2Wn3+aC2qYP1eA33jzDX3gmS0mqmPOuXvsuieIQD5gaZJBw2naJ
         3ZaGQ0az2OPxOVAshrBRzteTfxsGI8z1DlqGIluvb2u9fhJlyzjNIf8KOlg6x/clOWcd
         QOLkpObz4S81kH3kTbf9ZfGx2J8tETRisLZtKFwIOAI9OXehknAzH9XoNTXqvnq5ishK
         HJgg==
X-Forwarded-Encrypted: i=1; AL+hErHare8LQ0yl+iIHpZ0+uHl7jBRHmEOF1BfJlMIypxh4hrEeVIDK69Mr1zqxcb272nC/2bPy5o4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YhtMyerihHp6p7TO3kUmUt8akXIzIFE/SZKErcU9RFgvLgd+2
	cu/Lo3FA7X6vnMAtdbzbxn/7YEnJ2zy/kZiZvmAn8Ys5B7VtGtvLyrUuP5I95QjehiNSD5YTcyi
	mpE1k4tx9UXzoA54PQVm5YF+MPHcxoNLK4drOarFQ
X-Gm-Gg: AZFdTZc2mCdTl4Wtlsychy1tF7EUmQZ4m+6+LjBXPmzMCgBhFrIkysdII/C9mPnRDHW
	D5pPc6Xsp3ZqoKWwW5mxk85hzXVB3bgFltVWR3TTtftCX1/CvmstVgYlGa3Ka/G5VGNN3Q7FSzi
	itWWjzWjTIIT0cCHBN2UIc72aVy4xCG2WKxHWCjrVfSRAdrZ5Uxjmdvegnun4tcYe/9essre/P8
	2mVd2828TujzTB+O7Oa23ykOtkmfJl9JS6/Efyuf9PDPCL+wVUwe9Ry1Qj7f5XJK24aCjPPPKWE
	tFNkuX9rMoax9TgIpaJZ93w4xJ0lIu7oWul52XIMDou066Jv+RFDsnLgxjROfKxvmDqvZCVoIpW
	DDZJqvb6EHiKNihzq11v4ZXKN1s5agvIBo0P6Gtx4ekxp2AERqAnN1EBMNbeWp+7J0EAI
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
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

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
