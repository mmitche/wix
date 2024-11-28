// Copyright (c) .NET Foundation and contributors. All rights reserved. Licensed under the Microsoft Reciprocal License. See LICENSE.TXT file in the project root for full license information.

namespace WixInternal.Core.TestPackage
{
    using System;
    using System.Security.Principal;
    using Xunit;

    /// <summary>
    /// This test should only run when executing as an administrator.
    /// </summary>
    public class RequiresAdminFactAttribute : FactAttribute
    {
        /// <summary>
        /// Initializes a new instance of the <see cref="RequiresAdminFactAttribute"/> class.
        /// </summary>
        /// <param name="additionalMessage">The additional message that is appended to skip reason, when test is skipped.</param>
        public RequiresAdminFactAttribute(string additionalMessage = null)
        {
            WindowsPrincipal principal = new WindowsPrincipal(WindowsIdentity.GetCurrent());

            if (!principal.IsInRole(WindowsBuiltInRole.Administrator))
            {
                this.Skip = "This test requires administrator access to run.";

                if (!String.IsNullOrWhiteSpace(additionalMessage))
                {
                    this.Skip += $" {additionalMessage}";
                }
            }
        }
    }
}
