Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=DJHu+hLVSE7bYrEg+5w6vVRSnSVh8ExQ6WSHRWbpB6qKVsbYOYOubhlVZbcnCTiP/8iD
	 +pqJmTKP9CSE2Qlo/xzMx59e3pdNtNDQdQfnduimCGbFgHmCF/jInFNDhZr3aVM2qUU3D
	 BgN0R5Szqy0InX724q3nbVguJLtiZ3qgHOnVNxFeM83i/SxnKF9uyW0gLhPpdpZRWGxHR
	 +Ox2gEgcSjms9dWXfflvkBQm2ZyBecwS8Dq9w7mxeq3lX/0FDsHQdgK0F08FjxcMhcmhQ
	 /YKHCc8U40l1t4fdTunbadB7mwWeInbkFtKNkmFzclDmtJLKx9SaKV6VlgZWjpcx/1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=LpDgE3/7NGOSDfgMcxfoENPqhHOVFVa3I/mtIBMiQIFUBwfmDTgCKDWPDVwAnYYPVEdR
	 /YYEuPfH/UCIg3EcxqML8Ey4R+0J3vUN5KpYYSO3TRxY3l6UHC2IMMnJxuTT9Q9TRvq1f
	 10nrwMe4h+TNVMMwatnT0R7e3wHbRO1zMI4ZEBwL6WzMwvfy4sHqph3R0IuHZmi/ydoyk
	 YE6mWVqGP8L3kWGQPr9EjeUuxLzNjgA8m/7Zt8iWi8STQzdPxgeTMOCyaViHamYPo6PQ3
	 7L2Ch02AeLPbIQgedpwW6j9pfe6a31TUNlo1IfsmEVH+oSIrbMs5Q33jOzxb8YmJ2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F395606A680
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F395606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2989796a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=mDrCKA/ZR7+PT0Ilu0wX8v4sIRH6vJR/PE4oUGbWoicQbhfgX+2iFdP856dT8u5aS7
         fIr/zK15ebcFJla8+ZGcNTIWAXJc+VltdtycrRqbUq/oBfng8rDo3BOBqEHS1Gnu3Sqn
         G7zsP5G9Ke/fmuCEcy+tI1p+Yb7SLdBFdsRfiWFC6DDydSW5GHXV7v+hu7Mxk/jw2ISK
         ooTn7ERF7vC18EXrGbxntiRX9SGgKlruyaKVpRqW28jqfN0NdXmDlXgzgavXQBErqf6R
         0E9oh+lsDBM6BWEDO4+FDhVU5VBWnf80lbEtthaFKGbPKnlUY9yVtVrvmkEKtOkzD1kZ
         zDSg==
X-Forwarded-Encrypted: i=1; AL+hErE4Zf9g38rqIUdtW0aQlIKmDZqEArqeruLdz9CrDigXJUH8eZ90NQVUjg1DROdRaBFv1tCirzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEofFB45ztA2BtPddNqrxN6sIkVhLfprxaRk3Nx9oxhhSe7JjkV
	CWj/D3tTDedDI9h1kuPLZrV79Gun+6F6pkL+8e6YZhJOTxfnPwqvTDCUIapE5Wdd96ALhciixxn
	nqdSLTnk=
X-Gm-Gg: AZFdTZfiI+0Z3Y8iXYmoJnFwpEHf3SPSfZTH0Tb/zsW4SVZZ0Y0TEmujEKnZrBmB1lM
	qb+QStZeWjaAEr/rXarhDCgPJddB4jb0UF+wADG2AqmvcTxR//aZ/vSd84JnYz3lwcrm0QdIoPe
	kMF2W+eILdDC40/BgFQ2sl18azVGowvmHM9vJDYmbIZZJg9lh08tTgdXc9Rq5kFiu2VEAyBA23S
	gyqdU2qTLnkv1ehTEzW9qynsS1H4VQhdhtypeOUGgVvQuftzPRpHSwDv0joRifJieBf6j/xOxRn
	MWabppuMX4InNEiaSfEN8UgVjTnLQcq5HmXQJziYXcPSg5we2g7N7aP2rEc9DZAXOyriVXcf5dD
	AAA7baG3TT3mVQOVbp1pKJWnKFuYl30qyqFeodlmZjXizjH/bMwxZRURVeFaxYeTx+nEblaSBbg
	CH6zN9nn8wQXDYIMQ7Z3CyIDopZRBVOht1WQ5utPnBO5T0TNU2KL92fKDVanmAbwvFqfRdSmfrZ
	yT+5jNgiVBgVyaaq9l7BjIuOH6dzRU1vIApUU0MkynU9+ZpBeXnjszFduiFyce4kvlkwpveC94x
	08jPabxYRUnYGuIxTr7YE5QDEIMzvkp3IzrkfejPMhdUcFFk6w1nkY4vP1TSr3RKOvKIz57n8+g
	kYptgCLzrzqETdtGFNCLpxgC7
X-Received: by 2002:a05:6402:5019:b0:6bc:772e:d2b1 with SMTP id 4fb4d7f45d1cf-6cb35a536c5mr4147743a12.18.1797628340700;
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b284bdsm4138686a12.18.2026.12.18.13.12.20
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso422475766b.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4mjStSGYMfNctdC6oHOS1oMupt0f2kBBwjS70ALjX5rWzW0Aqg1PbZ9t4Wka6+Ni4ATGWhyw=@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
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
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
