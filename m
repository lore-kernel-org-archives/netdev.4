Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895013;
	b=q0e+R19PE9M98jr4coOWzSxvIxzVptRADpc/qzbRUb7lzzLTM1pVlFQVjpRG7leXAnjL
	 Epcyl7MFZvpCL5BUEhhZZChOacVSPpQTwt9TC1y+McXaAbjEQXYqASWFbRFrD1YA11+Xo
	 cPAAD6SRtajKqo/k9KTpJdXU0MEHqh4kLW3a2Zp+oejfVKYHldBevly+bfQG7l9OuweIE
	 fAE+/sYfgRqP+Z0tKY+kUMpg8PWQRgp3/uLFC4wGOvIHRnPzvqO3GqrfFIaPH+wGy0B9p
	 INnFksG4Ks3pZfoCQqXc+VXuxPy7T1Ux+AA6kXIeBcLgLH4A+ZYdUTej1MPdOhyMyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
	b=E26vjioRH2tzvOjBq07o5AHlBVfwSd9UiZHr+ZHzCktbRup0rcKvXEyCLeWJFSTaPPcn
	 V11DSxArMBe5IUo+6DDqBi82O8shHvassTpkVCCyTTEgLRb2k4BlKpXc34wmrVrM1yTQB
	 g3zSUyUznbhWHBy3JAfsi7kxX45YOm5HCghZTx+ku3Zgibj7xOuxm0z5XrN7a4sugyGYJ
	 IWGe/dFvqlTzNB9AKumhKeZfzx4ZQfj901vUgE8ftVwCSqdHCjwkjvlN6w+Gf3AAV3faB
	 zW0vfePZ/D74XOiN6LgK0xm7m85FSOhAhWVExO34O5fRMxpgAeTxUvUxz7UUekj7xzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAd3LDP9;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85874606A330
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85874606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAd3LDP9
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1114415f8f.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 01:30:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895011; x=1797499811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
        b=qAd3LDP9QQ1O2t7355H8eC5Y5egY5qKcgQ4eAo+qL57ljQYvq7aXBTpcwKefa/LPTD
         KTlioP5LjUphNftZsw2EkYcAA2FZfoic2/BXs598qBh9V51Ew/TutNtp0abSOpZcC1Qf
         iwMfWPppeq4N3z+x42df8ERzaDx0c8j5+GpOiqtf2s91p0q4D4klGbw1ECBBMqw6ja5l
         /IkyWJ8ZZ8Zi46PIPo+0eWZa99yW5kQ2sujOSs/1hdLlxnRTXUE731yGyApBJzWXwU5x
         aNcRgXjf0ov42dyy+bI+uJtb6PEZcflff1wxEBn7wMnel38goZ+Y8V6QCuNruXP1R7/A
         Yqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895011; x=1797499811;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CU1DQxJZjNOZ36D/vlytvU/fmydwegewlHvV++ilOmY=;
        b=pGX3rUPtD6+tyXqnG4CwfdT+g7X/qlcdDZElL4iNY+boV+QuhIklrITEMMPeoT3H8D
         Pj0vIFIsdAI7tM0BEVadWsEeOq7yD2ThDSRcKEvABluG6IDtzAkTme2IVQ/jadwO3EgQ
         kpA7NbNCqgN28QPG7/f/BpUtxX/EPQhA/xit1nF8COAXcx3b7/V/NNJY6Y3q6u7SZ29P
         hXpiySnoCU3/N8hJITZkYewj4J8Xk/Xvd1od+ZwIP9jzDfh+pi/LDjRgH2L5SmfUmAjq
         mU6X5wHaDnPMRnTazD7IK8TlA1X7v9jTDF+FJ1uzTwUSfQ9t0xakGUWf8QmpsJH2Ws2i
         j9Ww==
X-Forwarded-Encrypted: i=1; AL+hErG1LnasupINtPAdIR4BlvBy0BKKoj0t3Oz2e+Xa7W4JkmLPmEVEuiInOtWH9tlsx3K1LWbX99Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHENCrQQMd14FzOhqSe0Y87YgMB2o8NwXanl/XpacjUY0AXbqdR
	Utx7KldJGkxTtUVE57l4zMtHBm1KR6glJHUOs8yHJE3wg42Y6keNz3sk
X-Gm-Gg: AZFdTZdeb7v5/CWVf2iJ+EuTWHj0XRoDPNIWuq0lZwfcgE0DC0rl4eP0xRx1DufbmMl
	2wsF8orGx6L1n0yk1WU4+dHVcyNrIYH9HS4eq5sinXjUsftc76qKhH7/tMiQqUZcTpGhPiO8/FD
	ZtpF1G4/PbPNYpG9wgteH9/ItHSsduYmFUQ/RhgvaHtMSElyo6ha4A2+x8c/PaJ04pJdFlkq6vS
	g+uwx5/C838axpX8iVNs/ye4supuTMBHAsQeK4aO6fH73PhdIgd07o8rCRMVl/8n6wuUqHbyopc
	cywWH0v8C/pSrtkbbZ2TW86SZEAdEDdM/heIOBCzFVBU7kQ5MRhld/VguIJa/yVGCqafyGCtZxr
	F9RPrBu2ZEPwRK3AKjgO1yp5zF082iKQKYIMV4HQlQSGCxUNZjG3O+N4ULmtIANkldS206Dwu+7
	A9j4YxBe58pKdmtfgoor/RRKLY0b97mpIafsYM7j5B23ZWGs7S4sR+wKSKqBGvUNLE8ZkKOcsDk
	WPeFHD+PllSuQtWy3W+Zo1FKpIGhr6v7qmSzZ8efgsJIoJgoymSo0hQ5kriM+6YcFpOiHVkhix0
	GAJ15XueiyyPwPodREtqMAV3CYzoFpk8c5B/o5AiRJkdfoT3/FNFUYAsEz+U5keZpw==
X-Received: by 2002:a05:6000:4509:b0:4dd:f692:abfa with SMTP id ffacd0b85a97d-4e03fc98d1dmr6506491f8f.7.1796895010732;
        Thu, 10 Dec 2026 01:30:10 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6626168f8f.15.2026.12.10.01.30.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:30:10 -0800 (PST)
Date: Thu, 10 Dec 2026 09:30:08 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: Al Viro <viro@zeniv.linux.org.uk>, brauner@kernel.org, jack@suse.cz,
 gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
 johan@kernel.org, pablo@netfilter.org, fw@strlen.de, phil@nwl.cc,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, hawk@kernel.org,
 linux-fsdevel@vger.kernel.org, driver-core@lists.linux.dev,
 netfilter-devel@vger.kernel.org, coreteam@netfilter.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, kas@kernel.org,
 harry@kernel.org
Subject: Re: [PATCH 2/3] seq_file: let the opener choose the first buffer
 size
Message-ID: <20261210093008.759315d3@pumpkin>
In-Reply-To: <20261208222408.67218-3-usama.arif@linux.dev>
References: <20261208222408.67218-1-usama.arif@linux.dev>
	<20261208222408.67218-3-usama.arif@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 14:23:33 -0800
Usama Arif <usama.arif@linux.dev> wrote:

> The first read of a seq_file allocates a PAGE_SIZE buffer, and a record
> that doesn't fit makes seq_read_iter() free it and try again with twice
> the size.  sysfs_kf_seq_show() needs PAGE_SIZE for ->show(), and with a
> smaller buffer it forces that overflow until the buffer has grown to
> PAGE_SIZE.

seq_printf() could try to allocate a larger buffer before calling
vsnprintf() if there is unlikely to be enough space for the output.
I'd guess that most seq_printf() output less than 80 chars, so maybe 100?
Or make seq_printf() be a #define with a loop so that the real function
can return -EAGAIN to request a retry of the write having allocated
a larger buffer.
Clearly the allocate can't sleep so you still need the outer retry as
a fallback, but it will work most of the time.
You might need a list of buffers - yes I know the code is complicated
already.

> 
> Let the opener set the size of the first buffer and have sysfs ask for
> PAGE_SIZE, so that the default can shrink without every sysfs read on
> 64K pages going through 4K, 8K, 16K, 32K and 64K buffers.  Unlike with
> seq_preallocate(), the buffer is still allocated by the first read or
> seek, so sysfs files that are opened only for writing, or never read,
> don't pay for it.
> 
> Since the first allocation now uses m->size when it is set, clear it when
> growing the buffer fails.  Otherwise the next read would retry the size
> that just failed, even for a record that fits the default buffer, and
> fail again where it used to start over at PAGE_SIZE.

Aren't all reads of the same device likely to be the same length?

David

> 
> No functional change intended.
> 
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  fs/seq_file.c            | 32 ++++++++++++++++++++------------
>  fs/sysfs/file.c          | 10 ++++++++++
>  include/linux/seq_file.h | 15 +++++++++++++++
>  3 files changed, 45 insertions(+), 12 deletions(-)
> 
> diff --git a/fs/seq_file.c b/fs/seq_file.c
> index a4644cdda7e646..f4acbb8f9f2d35 100644
> --- a/fs/seq_file.c
> +++ b/fs/seq_file.c
> @@ -39,6 +39,14 @@ static void *seq_buf_alloc(unsigned long size)
>  	return kvmalloc(size, GFP_KERNEL_ACCOUNT);
>  }
>  
> +static char *seq_alloc_first_buf(struct seq_file *m)
> +{
> +	if (!m->size)
> +		m->size = PAGE_SIZE;
> +	m->buf = seq_buf_alloc(m->size);
> +	return m->buf;
> +}
> +
>  /**
>   *	seq_open -	initialize sequential file
>   *	@file: file we initialize
> @@ -99,11 +107,8 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	if (!offset)
>  		return 0;
>  
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			return -ENOMEM;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		return -ENOMEM;
>  	p = m->op->start(m, &m->index);
>  	while (p) {
>  		error = PTR_ERR(p);
> @@ -137,7 +142,11 @@ static int traverse(struct seq_file *m, loff_t offset)
>  	kvfree(m->buf);
>  	m->count = 0;
>  	m->buf = seq_buf_alloc(m->size <<= 1);
> -	return !m->buf ? -ENOMEM : -EAGAIN;
> +	if (!m->buf) {
> +		m->size = 0;
> +		return -ENOMEM;
> +	}
> +	return -EAGAIN;
>  }
>  
>  /**
> @@ -207,11 +216,8 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  	}
>  
>  	/* grab buffer if we didn't have one */
> -	if (!m->buf) {
> -		m->buf = seq_buf_alloc(m->size = PAGE_SIZE);
> -		if (!m->buf)
> -			goto Enomem;
> -	}
> +	if (!m->buf && !seq_alloc_first_buf(m))
> +		goto Enomem;
>  	// something left in the buffer - copy it out first
>  	if (m->count) {
>  		n = copy_to_iter(m->buf + m->from, m->count, iter);
> @@ -244,8 +250,10 @@ ssize_t seq_read_iter(struct kiocb *iocb, struct iov_iter *iter)
>  		kvfree(m->buf);
>  		m->count = 0;
>  		m->buf = seq_buf_alloc(m->size <<= 1);
> -		if (!m->buf)
> +		if (!m->buf) {
> +			m->size = 0;
>  			goto Enomem;
> +		}
>  		p = m->op->start(m, &m->index);
>  	}
>  	// EOF or an error
> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 02b98c109bbd1b..52be3f93e02b40 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c
> @@ -79,6 +79,12 @@ static int sysfs_kf_seq_show(struct seq_file *sf, void *v)
>  	return 0;
>  }
>  
> +static int sysfs_kf_seq_open(struct kernfs_open_file *of)
> +{
> +	seq_set_initial_size(of->seq_file, PAGE_SIZE);
> +	return 0;
> +}
> +
>  static ssize_t sysfs_kf_bin_read(struct kernfs_open_file *of, char *buf,
>  				 size_t count, loff_t pos)
>  {
> @@ -224,6 +230,7 @@ static const struct kernfs_ops sysfs_file_kfops_empty = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  };
>  
> @@ -232,6 +239,7 @@ static const struct kernfs_ops sysfs_file_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_file_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  };
> @@ -253,6 +261,7 @@ static const struct kernfs_ops sysfs_prealloc_kfops_rw = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_ro = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.no_splice	= true,
>  };
> @@ -263,6 +272,7 @@ static const struct kernfs_ops sysfs_no_splice_kfops_wo = {
>  };
>  
>  static const struct kernfs_ops sysfs_no_splice_kfops_rw = {
> +	.open		= sysfs_kf_seq_open,
>  	.seq_show	= sysfs_kf_seq_show,
>  	.write		= sysfs_kf_write,
>  	.no_splice	= true,
> diff --git a/include/linux/seq_file.h b/include/linux/seq_file.h
> index 834daff48b7da9..a74415e75214af 100644
> --- a/include/linux/seq_file.h
> +++ b/include/linux/seq_file.h
> @@ -90,6 +90,21 @@ static inline void seq_commit(struct seq_file *m, int num)
>  	}
>  }
>  
> +/**
> + * seq_set_initial_size - set the size of the first buffer
> + * @m: the seq_file handle
> + * @size: buffer size in bytes
> + *
> + * For ->show() methods that want at least @size bytes of buffer from the
> + * start.  Call it from ->open().  The buffer is still allocated by the
> + * first read or seek.  No effect once the buffer has been allocated.
> + */
> +static inline void seq_set_initial_size(struct seq_file *m, size_t size)
> +{
> +	if (!m->buf)
> +		m->size = size;
> +}
> +
>  /**
>   * seq_setwidth - set padding width
>   * @m: the seq_file handle

