Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197009;
	b=tzOPLyuqYqvk+fobQVygxRZK75c1y+QhmMk7QqI0IHP5Q1JD855vyvYmbmSKmEF0ZjVX
	 9UfbJonFJl5ni00GtJzTpnimHm1YJ/d6lKBfLPT8hfUfXf5bQoPAe2tnMX9PqKrqiIVJE
	 5VrdHlXdtXkvtmL7EL/X2V7kdMNuYgBQYO1pczlbXTC4vSh1nS3uidro//TO004D0TxUq
	 8uB7KuV5WB64zsY5GUcAVRnJKQ0yC0AUfe0mwsRclj9q1j2Ct/fG/ovdhRbm5LUCOOWkJ
	 OGeO6qxqKmciDYc+j/GMjaM2AWWrZYx9SJp3D0qs70aJsW0BnfFC+9Hv89/HAwVqOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ioAWpc5pZxjC3docv7WLkTa/Tre22c4u0qRe8+bVC4/s4VSrJWTmQyuPd6UG/VU/8wRJ
	 90FNvPlvbpc03iCPzAmWU634Lbvj/gmVrAIQLUiRGj9it/q0CgOpC+lVGz/tqoaAhO/wf
	 Xt8K5oWxsdiq6PKNImUNVU619caPdwCSx+HS1C0fDtFPvvnyzCnhz+Sh/4vzJBRbEHYKh
	 8nuzVPU76OHKmWBKEmval/BRHw/fN2gmhOSTFHc8+06ooMQ4BM4AVU/Bm07xJkIdte5vu
	 +gayFpgp/uiLblpE/QHuOekCL1oxW/1EBJHoEjW0Rg/DDxhXR5N+WXIjeum+fhHk9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/0GeYNN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0175606A32A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 11:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/0GeYNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5E491F000DA;
	Fri, 25 Dec 2026 11:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798197009;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/0GeYNN+hWgJ69MByuajV6GhahMUBMfNJeQiS7eHOA0E3psxRAFnAvteqyBGiX+Y
	 GfH2NeLLQcpiqT/IaVaUuUY3tRhSGJBBxoww5TVDeCXYHQVVqLsDJlbbLNqJkQzuWi
	 eIMJYCklvF7+Yu/OSynoTnESX1cAOGt2cxrIyYhS5LQPJXEMjs9DA6K3LWcNaqQRmh
	 r3GXyaUSc0UGqSwGz7J4omnXtfMUjZ1WH3ffbnw2Zh03WpBzf+4ADaXuuRgkStcB+u
	 HDVoIHA4ky9L87+4TAJnaS+98oohClsxD6F83yXfLyFXK+cdLA6dTESaW2jE5H5PnQ
	 E10pUTN8MXUIw==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] i40e: map RDMA vector zero to its head register
Date: Fri, 25 Dec 2026 11:10:08 +0000
Message-ID: <179819700816.3287.7345435598390798969@kernel.org>
In-Reply-To: <20261225110719.158631-1-shawnq1@163.com>
References: <20261225110719.158631-1-shawnq1@163.com>
Auto-Submitted: auto-generated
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

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
