Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109291;
	b=3UIE2O80JZEB+ABUI3MOQ3K1r3NtAqWS4D6G/XsEpG4ivNs78CVlV1bY6/RfsZjgmYj8
	 /kZeu4DlA+2JZ+vq5szqYaLK/KhPYS5Jt8R89ZgxWW4iMmleQ0pu6Nh3Gcf+PfqBOh4FB
	 1jHM42pBUqk0YC+gbf7HH9mLq8xvYYQh61j7Eg5n9I/8YU8KRJUkopxURXsx7/qkjzGN5
	 /uopG70BN0jFf1AYOzLNbxgOqaYwJLTOvCI28kBoErRhxo5rv3Ab8Ndp594hP7RPhk/J+
	 FOaessG+SjhtRaqLpSSKi0uBhxnQe+xE0lf4PBsezF2gsoQNym26aJYH1CPxKZrmL9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
	b=qD0ioQ6Trb73qe0ynVeQfahDVHb5Q98GyoQa35JR2kMTpbUFb5HodFLAvDXXhYFsk4Dy
	 XOe7s7TMnAG0yqYgG8K6k9sNWvN+DbWYRdzC8IIdgghN6TN6q8svcNfQ6i5Mt1SlSAtpS
	 HW9l0u04pzIPBpRjvUZ35gRVdlXB3hGZKaXdvPQXQw3anuRWdoB1iH3GvHgtpjtbnq0ag
	 ruopIvT1c0KA0hwtIfd4dbzLpNMVkLMBWM722okgfGk2nihZ1ShuAMHqj8WeMrzUhKrjw
	 7FHmdH2prdmIIkVg1HqSOdrFQ4CLesxH4GpxCSaJDoBHLQaIee0nw3P2VjqdVopoxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D37606A68D
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 07:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D37606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1ffcso1573471a12.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 23:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109289; x=1796714089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=JvPEhV7C4yZUqUzlVf22nRrKpoHF2+QQth5DQJ3bapk4KPGu4uix28dzaozIxB4qNK
         9GXCOf24rSA9PHt4wYs2dWFUmBabKMgcb9Ep7Ivjj6Vj/KPUgbGx0v569vdoDxwugXdd
         Xsp1wxgptuUdLaFC6hxck6wu77AR/7Z9DaOZ1BkEiFeGzCMrdlYWMvbKye93bVYd+/i3
         qM1dUgvId+tceFS7oF+uNTDDCKupWqGHnPQk7vAceNrUkwdBJC8DQlAi8BDhEIprC0DZ
         utyzMY1Yl1JYwcsvuCiT15pHxDz5Cq8IMBruO5IbpUFNf9TWWal61M1+9HSpeXqydahk
         iwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109289; x=1796714089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=OSC5vey5dLvmDmbmGYltmsVMqNnlFvQ+8z7GDzG8HEQY5EQT78D8Sg6MGuILVbHDHx
         rbfbnruw0gPAClK/MHeJ8SKz1MbAluuZO957cxMW5yfhf38bm2yMuZiJrQcL3ui75oo6
         ycHaBpWmSEcyxbnChM0BfGom24fYK1mfYgcwKiFxCj0OKJAqotDJ4Qe+JjXzJY4lW6JU
         JLGlHXvP0/c8lL8B5E0PPkwFJj2AbPcdZrxLVHKMpamNVbiVsPltVYVFgoS9fSCIPZv4
         kVst65Ggu1BTfYKltD5bfskIZ05FCZxonxYepqwfiHqhftyN+JcYH0WXInvTSa1dSh19
         5lfQ==
X-Forwarded-Encrypted: i=1; AL+hErG5Eo7RtCncCLXCcgRQB2ifm9LlYnjJdIXbxbPVkBaYTn+JqNGhJsiV0PpfbSeFeQ9dWXzySVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w5Ly2hCCj/prItcxbOVf3rjEXqmq/lpQPXtUVKuTcdyPC/fIu
	7jqk8xuGI5k5KEMnToIs/T+925ZEfCL3XkbxmENtUQBA7cjHLxnJ8qvI
X-Gm-Gg: AZFdTZfnCkB4eE3EPgCq1t7xRkYjWKmue85KF6OOqh97KMzbTAvOii7h/6INppbV91U
	Eh2hoWefJn+WiRHP63v8b1o23kZfHalbpygB1a66R8dZHcORIbpq4OyrmlfJruvGa7Jno9VDW2s
	gHFteOXvbscmW/sXQI39T8JslWqvQyZ6HXI8QfMM55gAu1NUW5CD1YmRtmRHZdl7mzMMKehpQyO
	mkPKq3jDR+TmAlurjuGaBDk9UZF9/SeVMs1AiALsPr3PVOgyXxH0x7il6A0oBG/uThKMYdQuACx
	MIwAY5jZ1SEgpvh/Q0HwaS5sag2fnT32taCbMhqyeflAkIUtKMRFXEd5UNGOJ9tanrfmTkyXau8
	8ceWvna7QFgQwTL5TbLbwZgbwEyO8+O/+Sw5cH6niy4t9bElJVAkYYMH/TsTSJt+OQ2jUc9+PvT
	3bFS+Bu5N2U0TOoprV7FL4SHEdKFmuqUYqWNkXywTzmHeQVdOQiW8Tx8bCsfwDVDaAkVlNhnpjy
	75Xa3ApHYX5oruuz4HbqLez94mgJSeqkE1rhZPAkywHiZZEjuAjipVgfztNSBohJdUEVdo6lC3D
	d6XTI8r7re5yWrVpeJqpxqPyiJ+8peSqFFmaeklSUAzvrC/64dRqxO/tV+sPdBD24m4ZXwU=
X-Received: by 2002:a05:6402:1501:b0:6b7:c8fb:53cc with SMTP id 4fb4d7f45d1cf-6ba37c90e31mr24108232a12.1.1796109288721;
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15338010a12.4.2026.11.30.23.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:14:39 +0100
Message-ID: <20261201071439.7704-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.

Thanks,
Omokefe
